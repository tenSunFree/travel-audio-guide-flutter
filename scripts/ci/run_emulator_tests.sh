#!/usr/bin/env bash
#
# scripts/ci/run_emulator_tests.sh
#
# CI-only Android emulator wrapper.
#
# Responsibilities:
#
#   1. Wait for emulator
#   2. Disable automatic rotation
#   3. Warm up the Android build, retrying transient HTTP 429 failures
#   4. Run integration tests for requested rotations
#   5. Collect diagnostics on failure
#   6. Restore natural orientation before exit
#
# The actual Flutter integration-test command remains in:
#
#   scripts/integration_test.sh
#
# Environment:
#
#   DEVICE_ID
#     adb serial
#     default: emulator-5554
#
#   ROTATIONS
#     Space-separated Android user_rotation values.
#
#       0 = natural orientation
#       1 = natural orientation + 90 degrees
#
#     default: "0"
#
#   LABEL
#     Artifact directory label.
#     default: local
#
#   FLAVOR
#     Forwarded to scripts/integration_test.sh.
#     default: staging
#
# Example:
#
#   DEVICE_ID=emulator-5554 \
#   ROTATIONS="0 1" \
#   LABEL=tablet-api36 \
#   FLAVOR=staging \
#   bash scripts/ci/run_emulator_tests.sh
#

set -euo pipefail

cd "$(dirname "$0")/../.."

DEVICE_ID="${DEVICE_ID:-emulator-5554}"
ROTATIONS="${ROTATIONS:-0}"
LABEL="${LABEL:-local}"
FLAVOR="${FLAVOR:-staging}"

OUT_DIR="build/ci-artifacts/${LABEL}"

mkdir -p "$OUT_DIR"


# ---------------------------------------------------------------------------
# adb helper
# ---------------------------------------------------------------------------

adb_device() {
    command adb -s "$DEVICE_ID" "$@"
}


# ---------------------------------------------------------------------------
# Diagnostics
# ---------------------------------------------------------------------------

collect_diagnostics() {
    local status=$?

    # Disable the EXIT trap while this function is executing.
    trap - EXIT

    if [[ $status -ne 0 ]]; then
        echo ""
        echo "==> Integration tests failed (exit=$status)"
        echo "==> Collecting emulator diagnostics..."

        adb_device logcat -d -v threadtime \
            > "$OUT_DIR/logcat.txt" \
            2>&1 || true

        adb_device exec-out screencap -p \
            > "$OUT_DIR/screen.png" \
            2>/dev/null || true

        adb_device shell dumpsys window displays \
            > "$OUT_DIR/window-displays.txt" \
            2>&1 || true

        adb_device shell dumpsys activity activities \
            > "$OUT_DIR/activities.txt" \
            2>&1 || true

        adb_device shell getprop \
            > "$OUT_DIR/getprop.txt" \
            2>&1 || true
    fi

    # Always leave the emulator in natural orientation.
    adb_device shell settings put system user_rotation 0 \
        >/dev/null 2>&1 || true

    exit "$status"
}

trap collect_diagnostics EXIT


# ---------------------------------------------------------------------------
# Wait for emulator
# ---------------------------------------------------------------------------

echo "==> Waiting for emulator: $DEVICE_ID"

adb_device wait-for-device

# Android can report adb-ready before boot is actually complete.
echo "==> Waiting for Android boot completion..."

for _ in {1..60}; do

    BOOT_COMPLETED="$(
        adb_device shell getprop sys.boot_completed \
            2>/dev/null \
            | tr -d '\r'
    )"

    if [[ "$BOOT_COMPLETED" == "1" ]]; then
        break
    fi

    sleep 2
done

BOOT_COMPLETED="$(
    adb_device shell getprop sys.boot_completed \
        2>/dev/null \
        | tr -d '\r'
)"

if [[ "$BOOT_COMPLETED" != "1" ]]; then
    echo "ERROR: emulator did not finish booting."
    exit 1
fi


# ---------------------------------------------------------------------------
# Device information
# ---------------------------------------------------------------------------

MODEL="$(
    adb_device shell getprop ro.product.model \
        | tr -d '\r'
)"

API="$(
    adb_device shell getprop ro.build.version.sdk \
        | tr -d '\r'
)"

ANDROID_VERSION="$(
    adb_device shell getprop ro.build.version.release \
        | tr -d '\r'
)"

SIZE="$(
    adb_device shell wm size \
        | tr -d '\r' \
        | tail -n 1
)"

DENSITY="$(
    adb_device shell wm density \
        | tr -d '\r' \
        | tail -n 1
)"

echo ""
echo "==> Emulator"
echo "    id      : $DEVICE_ID"
echo "    model   : $MODEL"
echo "    Android : $ANDROID_VERSION"
echo "    API     : $API"
echo "    size    : $SIZE"
echo "    density : $DENSITY"
echo "    flavor  : $FLAVOR"
echo "    rotation: $ROTATIONS"
echo ""


# ---------------------------------------------------------------------------
# Orientation setup
#
# Disable accelerometer-controlled rotation so user_rotation is deterministic.
# ---------------------------------------------------------------------------

adb_device shell settings put system accelerometer_rotation 0


# ---------------------------------------------------------------------------
# Gradle warm-up
# ---------------------------------------------------------------------------

warm_up_android_build() {
    local attempt status log_file target
    local -a delays=(45 90)

    # Use the same Flutter selection and APK flavor as the integration suite.
    source "scripts/_fvm.sh"

    # Build with an integration test as the entrypoint, like the suite does.
    # lib/main_<flavor>.dart imports a git-ignored Firebase options file that
    # CI does not restore for these hermetic tests, so it cannot be used here.
    target="$(find integration_test -name '*_test.dart' | LC_ALL=C sort | sed -n '1p')"
    if [[ -z "$target" ]]; then
        echo "ERROR: no integration_test/*_test.dart file found for the warm-up."
        return 1
    fi
    echo "==> Warm-up target: $target"

    for attempt in 1 2 3; do
        log_file="$OUT_DIR/gradle-warmup-attempt-${attempt}.log"
        echo "==> Android build warm-up (attempt $attempt/3)"

        # A real APK build fails on unresolved dependencies; a Gradle
        # dependencies report can succeed even when dependencies are FAILED.
        # FLUTTER_CMD is intentionally unquoted (it may be 'fvm flutter').
        if $FLUTTER_CMD build apk --debug --flavor "$FLAVOR" \
            -t "$target" --no-pub 2>&1 | tee "$log_file"; then
            return 0
        else
            status=$?
        fi

        if ! grep -Eqi 'status code:? 429|HTTP/[0-9.]+ 429|429 Too Many Requests' "$log_file"; then
            echo "ERROR: warm-up failed without an HTTP 429; not retrying."
            return "$status"
        fi

        if [[ "$attempt" -eq 3 ]]; then
            echo "ERROR: HTTP 429 persisted after three warm-up attempts."
            return "$status"
        fi

        echo "==> HTTP 429; retrying in ${delays[attempt-1]} seconds."
        sleep "${delays[attempt-1]}"
    done
}

# Fail before running the suite if the Android build cannot complete.
warm_up_android_build


# ---------------------------------------------------------------------------
# Integration test runs
# ---------------------------------------------------------------------------

for rotation in $ROTATIONS; do

    case "$rotation" in
        0|1|2|3)
            ;;
        *)
            echo "ERROR: invalid user_rotation: $rotation"
            exit 1
            ;;
    esac

    echo ""
    echo "============================================================"
    echo "Integration tests"
    echo "Rotation: $rotation"
    echo "============================================================"
    echo ""

    adb_device shell settings put system user_rotation "$rotation"

    # Allow WindowManager + Flutter surface to settle.
    sleep 3

    echo "==> Window rotation"

    adb_device shell dumpsys window displays \
        2>/dev/null \
        | grep -m1 -E 'mCurrentRotation|rotation=' \
        || true

    echo ""
    echo "==> Running Flutter integration suite"
    echo ""

    DEVICE_ID="$DEVICE_ID" \
    FLAVOR="$FLAVOR" \
        bash scripts/integration_test.sh

done


# ---------------------------------------------------------------------------
# Success
# ---------------------------------------------------------------------------

echo ""
echo "============================================================"
echo "All emulator integration tests passed."
echo "============================================================"
