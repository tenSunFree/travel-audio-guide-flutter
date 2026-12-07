# travel-audio-guide-flutter

[![CI](https://github.com/tenSunFree/travel-audio-guide-flutter/actions/workflows/ci.yml/badge.svg)](https://github.com/tenSunFree/travel-audio-guide-flutter/actions/workflows/ci.yml)
[![CD](https://github.com/tenSunFree/travel-audio-guide-flutter/actions/workflows/cd.yml/badge.svg)](https://github.com/tenSunFree/travel-audio-guide-flutter/actions/workflows/cd.yml)
[![Staging Distribution](https://github.com/tenSunFree/travel-audio-guide-flutter/actions/workflows/deploy-staging.yml/badge.svg)](https://github.com/tenSunFree/travel-audio-guide-flutter/actions/workflows/deploy-staging.yml)
[![RC Distribution](https://github.com/tenSunFree/travel-audio-guide-flutter/actions/workflows/deploy-rc.yml/badge.svg)](https://github.com/tenSunFree/travel-audio-guide-flutter/actions/workflows/deploy-rc.yml)
[![Integration Test](https://github.com/tenSunFree/travel-audio-guide-flutter/actions/workflows/integration-test.yml/badge.svg)](https://github.com/tenSunFree/travel-audio-guide-flutter/actions/workflows/integration-test.yml)
[![codecov](https://codecov.io/gh/tenSunFree/travel-audio-guide-flutter/graph/badge.svg)](https://codecov.io/gh/tenSunFree/travel-audio-guide-flutter)
[![Flutter](https://img.shields.io/badge/Flutter-3.44.9-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.12.0-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![Platforms](https://img.shields.io/badge/Platforms-Android%20%7C%20iOS%20%7C%20Web-607D8B)](#flutter-web)
[![Web Hosting](https://img.shields.io/badge/Web%20Hosting-Firebase%20Hosting-FFCA28?logo=firebase&logoColor=black)](#flutter-web)
[![Edge Proxy](https://img.shields.io/badge/Edge%20Proxy-Cloudflare%20Workers-F38020?logo=cloudflare&logoColor=white)](#taipei-api-cors-proxy)
[![Architecture](https://img.shields.io/badge/Architecture-Clean%20%2B%20Feature--First-4CAF50)](#architecture)
[![State](https://img.shields.io/badge/State-Riverpod-1565C0)](https://riverpod.dev)
[![Data](https://img.shields.io/badge/Data-Offline--First%20%2B%20Drift-009688)](#offline-first-experience)
[![Auth](https://img.shields.io/badge/Auth-Supabase-3FCF8E?logo=supabase&logoColor=white)](#authentication--profile)
[![Interop](https://img.shields.io/badge/Interop-Pigeon-673AB7)](https://pub.dev/packages/pigeon)
[![Testing](https://img.shields.io/badge/Testing-Unit%20%2B%20Widget%20%2B%20Integration-FF9800)](#testing)
[![Monitoring](https://img.shields.io/badge/Monitoring-Sentry-362D59?logo=sentry&logoColor=white)](#observability-and-analytics)
[![Analytics](https://img.shields.io/badge/Analytics-Firebase-FFCA28?logo=firebase&logoColor=black)](#observability-and-analytics)
[![Distribution](https://img.shields.io/badge/Distribution-Firebase%20App%20Distribution-FFCA28?logo=firebase&logoColor=black)](#git-workflow--cicd)
[![CodeRabbit Reviews](https://img.shields.io/badge/Code%20Review-CodeRabbit-FF6B35)](https://coderabbit.ai)
[![Dependabot](https://img.shields.io/badge/Dependencies-Dependabot-025E8C?logo=dependabot&logoColor=white)](https://github.com/tenSunFree/travel-audio-guide-flutter/security/dependabot)
[![style: very good analysis](https://img.shields.io/badge/style-very_good_analysis-B22C89.svg)](https://pub.dev/packages/very_good_analysis)

---

## Introduction

Travel audio guide app with local content caching, offline browsing, audio download, offline
playback, and a built-in media player, built using Riverpod, Drift, and Clean Architecture.

The same codebase also builds for Flutter Web, deployed to Firebase Hosting (see
[Flutter Web](#flutter-web) and [Web Platform Support](#web-platform-support)).

This project is for learning and technical practice.

See [CHANGELOG.md](./CHANGELOG.md) for release history.

---

## Related Backend

This app connects to a Go backend for authentication-aware profile management:

- [travel-audio-guide-go](https://github.com/tenSunFree/travel-audio-guide-go)

The backend provides a RESTful API built with Go, chi, PostgreSQL, pgxpool, sqlc, Supabase JWT (
ES256/JWKS), and Docker.
It handles JWT verification and user profile management.

The Flutter client authenticates directly against Supabase Auth, then attaches the resulting session
JWT to every request sent to this backend. See [Authentication & Profile](#authentication--profile)
below for how the two sides fit together.

---

## Preview

<p align="left">
  <img src="https://i.postimg.cc/zGzpG1Kv/Screenshot-20260609-220517.png" width="160"/>
  <img src="https://i.postimg.cc/jSMcWk4v/Screenshot-20260609-220206.png" width="160"/>
</p> 
<p align="left">
  <img src="https://i.postimg.cc/DZNmrcFJ/Screenshot-20260510-130756.png" width="160"/>
  <img src="https://i.postimg.cc/V6h5qF1f/Screenshot-20260510-130807.png" width="160"/>
  <img src="https://i.postimg.cc/RFYq7T9t/Screenshot-20260510-130814.png" width="160"/>
  <img src="https://i.postimg.cc/wvr3XkH3/Screenshot-20260510-130835.png" width="160"/>
</p> 
<p align="left">
  <img src="https://i.postimg.cc/brv12g1R/Screenshot-20260506-015654.png" width="160"/>
  <img src="https://i.postimg.cc/HnLbKD1R/Screenshot-20260506-014008.png" width="160"/>
  <img src="https://i.postimg.cc/NGb45rYP/368017.jpg" width="160"/>
  <img src="https://i.postimg.cc/PJ26XgL1/Screenshot-20260512-214659.png" width="160"/>
  <img src="https://i.postimg.cc/0j8WqkNk/Screenshot-20260512-214724.png" width="160"/>
</p> 
<p align="left">
  <img src="https://i.postimg.cc/J0hjBxjq/Screenshot-20260506-014016.png" width="160"/>
  <img src="https://i.postimg.cc/MTyvdBRR/Screenshot-20260603-233535.png" width="160"/>
  <img src="https://i.postimg.cc/3w8WGKTT/2.png" width="160"/>
  <img src="https://i.postimg.cc/YSd0fJpV/3.png" width="160"/>
  <img src="https://i.postimg.cc/QM8V7X3r/4.png" width="160"/>
</p> 
<p align="left">
  <img src="https://i.postimg.cc/zvfTR7T0/Screenshot-20260506-014013.png" width="160"/>
  <img src="https://i.postimg.cc/CLdwKD1R/Screenshot-20260603-233849.png" width="160"/>
  <img src="https://i.postimg.cc/5Ns3cK1B/368412.jpg" width="160"/>
  <img src="https://i.postimg.cc/2y2Hksq4/Screenshot-20260512-214810.png" width="160"/>
</p> 
<p align="left">
  <img src="https://i.postimg.cc/9fmz9WjS/5.png" width="160"/>
  <img src="https://i.postimg.cc/k5RgrwK1/Screenshot-20260514-125214.png" width="160"/>
</p> 

---

## Features

### Travel Content

- Browse attractions, audio guides, and activities from the Taipei Travel Open API
- Home page displays time-based recommendations, currently open attractions, and ongoing activities
  with direct navigation to filtered list views
- View attraction and activity detail pages with HTML description rendering
- Display activity metadata including event period, organizer, venue, ticket information, and
  related links
- Tap venue phone numbers to launch the native dialer
- Open external links and related URLs via `url_launcher`
- Network images loaded with disk caching and pixel-ratio-aware memory decoding to reduce redundant
  downloads and memory usage on Android and iOS; on Web the browser loads them (see
  [Web Platform Support](#web-platform-support))

### Offline-First Experience

- Cache-first architecture: serve content from the local Drift database instantly, then refresh from
  remote APIs
- Paginated API synchronization with upsert to keep local data up to date
- Offline browsing for previously synced travel content
- Reactive UI updates driven by Drift DAO streams
- Skeleton loading placeholders while remote data is loading and the local cache is empty

### Audio Guide

- Audio guide detail page with cover image, introduction, practical information, and playback
  controls
- Local `.mp3` download with file existence detection to avoid redundant downloads
- Offline playback for downloaded audio guides
- In-app audio player with play / pause state management
- Live step counting via Android sensor integration during audio guide playback
- Post-walk session summary after completing an audio guide walk

### Activity Integration

- Add activity dates to the native calendar as all-day events
- Correctly handle long-running exhibitions by applying an end-date offset for iOS all-day calendar
  events
- Share activity details through the native system share sheet

### Filtering and UX

- Sort and filter bottom sheets for attractions, audio guides, and activities
- Attraction list supports open status filter (currently open) and time slot recommendation filter (
  morning / afternoon / evening / night)
- Activity list supports activity status filter (all / currently available / coming soon within 7
  days)
- Home section action buttons navigate directly to filtered list pages with query parameters
- Active filter summary bars showing current filter conditions
- Consistent loading, empty state, and error state handling across all list pages

### Authentication & Profile

- Guest-first: attractions, activities, audio guides, offline playback, nearby recommendations, and
  the local journey/reminder list all work without signing in — the app's default route is Home, not
  Login
- Login is an optional feature and never the app's forced entrance (a route listed in
  `protectedPaths` would still redirect to `/login`). The account entry on the "My Journey" tab is
  currently hidden behind `FeatureFlags.accountEntry` (`lib/core/feature_flags/feature_flags.dart`,
  default `false`) while login is not shipped. Set the flag to `true` when the login feature is
  ready for rollout; the auth integration tests enable it explicitly, so the login/logout journey
  stays covered
- Email/password authentication via Supabase Auth, with sign-up and sign-in flows
- Session persistence across app restarts through the Supabase Flutter SDK; no manual token refresh
  logic required
- A dedicated `backendDioProvider` automatically attaches the current Supabase session's JWT as an
  `Authorization: Bearer` header on every request to the Go backend, kept as a separate Dio client
  from the one used for the Taipei Travel Open API; when signed out, requests are simply sent without
  the header instead of being blocked
- GoRouter redirect rules are whitelist-based: only routes explicitly listed in `protectedPaths`
  (`lib/core/router/auth_redirect.dart`) require a signed-in user — currently empty, reserved for
  future cloud-sync / personalization features. A signed-out user hitting a protected route is sent
  to `/login?from=<original path>` so they land back where they started after signing in
- Post-login navigation is owned entirely by `LoginPage`, not the router: it `pop`s back when pushed
  manually, or `go`s to the `from` route when redirected from a protected page. The router
  intentionally does not also redirect a signed-in user away from `/login`, to avoid both sides
  navigating on the same auth-state change
- User profile (`display_name`, `avatar_url`, `preferred_language`) is fetched from and updated
  through the Go backend's `GET`/`PUT /api/v1/me` endpoints only when signed in; the backend
  auto-creates a profile on first sign-in
- The Flutter client never sends `user_id` directly — it is derived server-side from the verified
  JWT's `claims.sub`

### Architecture

- Clean Architecture with separation of data, domain, and presentation layers
- Feature-first project structure
- State management with `flutter_riverpod` (`^3.4.2`); a handful of controllers still use the
  legacy `StateNotifier`/`StateNotifierProvider` API via `package:flutter_riverpod/legacy.dart`
  pending a follow-up migration to `Notifier`/`AsyncNotifier`
- Immutable domain entities, API models, and UI states with Freezed
- Local persistence with Drift and generated DAOs
- HTTP client with Dio and centralized request / response logging via Talker
- Type-safe Android native method channels generated with Pigeon
- Selected Clean Architecture boundaries and team conventions are enforced at analysis time through
  a project-owned Dart Analyzer Plugin (`packages/app_lints`) rather than relying solely on
  documentation and code review — see [Architecture Enforcement](#architecture-enforcement)

### Testing

- Unit tests for domain use cases and data repositories across activity, attraction, and audio guide
  features
- Mocked repository, remote data source, and local data source dependencies with `mocktail`
- Verified Model → Entity mapping, pagination behavior, download flow, local file existence checks,
  and exception propagation
- Widget tests for `AudioGuideListPage` covering loading state, populated list, empty state, error
  state, download/play button rendering, AppBar display, and reactive stream updates
- Widget tests for `AudioGuideTile` and `ConditionSummaryBar` covering display states, label
  rendering, reset button visibility, and tap callback behavior
- Shared test infrastructure in `test/test_helpers` with reusable entity fixtures, fake remote data
  sources, in-memory Drift database setup with provider overrides, and a fake playback service for
  isolating audio controller tests
- Local CI check script (`scripts/check.sh`) — run automatically via the `pre-push` hook — validates
  formatting, static analysis, tests with coverage enabled, and a staging debug APK build, and
  verifies that `coverage/lcov.info` is generated and contains valid source-file records
- Local coverage tooling (`scripts/coverage.sh`) generates LCOV coverage data and an HTML coverage
  report via `genhtml` or `lcov-viewer` for file-by-file and line-by-line inspection
- Test coverage is tracked via Codecov and uploaded automatically from CI (
  `flutter test --coverage` → `coverage/lcov.info`)
- App-level integration tests under `integration_test/` run the real app on a device or emulator
  and cover four critical user journeys: guest-first browsing (splash → welcome → home → attraction
  list → detail), offline-first behavior (cached Drift data stays visible when the API fails),
  audio guide download → real file write → playback, and optional login → logout back to guest
- Integration tests are hermetic: the real `GoRouter`, Riverpod graph, Drift database, controllers,
  and UI run unchanged, and only the external boundaries are faked — the HTTP transport
  (`HttpClientAdapter`), Supabase Auth, audio playback, notifications, and analytics — so they need
  no network, no secrets beyond the staging Firebase file, and never touch production data
- The fake API is strict: any request it does not recognize returns 404 and fails the test, so a new
  or renamed endpoint cannot be silently swallowed
- `pumpTestApp` defaults to `accountEntryEnabled: false` so integration tests match the shipped
  state (login entry hidden); only `auth_flow_test.dart` opts in
- Integration tests are intentionally excluded from `flutter test --coverage` and Codecov; their
  signal is "critical journeys pass", not a coverage percentage
- In CI the integration suite runs on an Android emulator compatibility matrix sampled along
  independent axes (OS level, screen class, orientation) instead of a full API × device × rotation
  product; physical-device checks (Pixel and Samsung) remain a manual pre-release step

### Code Quality

- Static analysis baseline upgraded from `flutter_lints` to [
  `very_good_analysis`](https://pub.dev/packages/very_good_analysis) (10.2.0), a stricter,
  community-adopted Dart/Flutter lint set
- Generated files (`*.g.dart`, `*.freezed.dart`, per-flavor Firebase config) are excluded from
  analysis to keep signal-to-noise high
- The `very_good_analysis` baseline runs through the standard `flutter analyze` command; the
  standalone `packages/app_lints` package resolves its own dependencies before analysis in both CI
  and `scripts/check.sh`
- Custom lint rules are enforced by `scripts/quality/analyze-dart.sh`, which runs
  `dart analyze --fatal-infos` on explicit file paths, because `flutter analyze` and directory-wide
  analysis can pass silently without reporting the custom diagnostics. A built-in negative probe
  proves the plugin is active before a clean result is trusted — see
  [Static Analysis](#static-analysis)
- Lint violations are blocked at three points: the `pre-commit` hook (staged files), the `pre-push`
  hook via `scripts/check.sh`, and CI (`Static analysis` and `Custom lint analysis` steps in
  `ci.yml`, `cd.yml`, `deploy-rc.yml` and `deploy-staging.yml`)
- A project-owned [`analysis_server_plugin`](https://pub.dev/packages/analysis_server_plugin)-based
  analyzer plugin (`packages/app_lints`) enforces selected Clean Architecture dependency rules and
  team naming/logging conventions as analyzer diagnostics —
  see [Architecture Enforcement](#architecture-enforcement)
- `pubspec.yaml` dependency ordering is enforced by the built-in `sort_pub_dependencies` lint and
  can be auto-fixed on demand by `scripts/quality/sort_pubspec_dependencies.py`

### Architecture Enforcement

The project includes a custom [
`analysis_server_plugin`](https://pub.dev/packages/analysis_server_plugin)-based Dart Analyzer
Plugin under `packages/app_lints/`.

It converts selected architecture boundaries and team conventions into diagnostics reported directly
through the standard analyzer pipeline. The same rules are shown in the IDE and enforced by
`scripts/quality/analyze-dart.sh` in the `pre-commit` hook, `scripts/check.sh` and the CI / release
workflows (see [Static Analysis](#static-analysis)), because `flutter analyze` alone can silently
skip them.

#### Enabled rules

- `avoid_domain_data_import` — prevents domain code from importing the data layer, keeping
  dependency direction pointed inward toward domain abstractions
- `avoid_domain_flutter_import` — prevents domain code from importing `package:flutter/*`, keeping
  business logic independent from the Flutter framework
- `avoid_presentation_data_import` — prevents production presentation code from importing data-layer
  implementations directly; presentation should depend on domain abstractions such as UseCases or
  repository interfaces, while DI wires concrete implementations
- `avoid_debug_print` — prevents direct top-level `print()` / `debugPrint()` calls in favor of the
  centralized `AppLogger`, keeping application logging consistent through Talker
- `usecase_naming_convention` — enforces the `*UseCase` suffix for UseCase classes under
  `domain/usecases/`, while allowing supported helper types such as `*Params`, `*Result`, and
  `*Command`

#### Temporarily disabled rule

- `avoid_cross_feature_import` — implemented and verified, but currently disabled while the existing
  cross-feature dependency graph is reviewed and explicit policies are defined for legitimate
  composition points such as the app shell, navigation, DI, and public feature APIs

Tests remain fully analyzed by Dart and `very_good_analysis`. Architecture-specific custom
diagnostics may selectively exclude test paths where unit, widget, or integration tests need to
compose collaborators differently from production code.

Rules are registered in `packages/app_lints/lib/main.dart` and enabled individually through the root
`analysis_options.yaml`:

```yaml
plugins:
  app_lints:
    path: packages/app_lints
    diagnostics:
      avoid_domain_data_import: true
      avoid_domain_flutter_import: true
      avoid_presentation_data_import: true
      avoid_debug_print: true
      usecase_naming_convention: true
      avoid_cross_feature_import: false
```

`packages/app_lints` is a standalone Dart package with its own `pubspec.yaml` and
`analysis_options.yaml` — it is loaded through the analyzer `plugins:` configuration rather than as
a regular `pubspec.yaml` dependency of the main app. Because it is an independent Dart package, its
dependencies are resolved separately with `dart pub get`; both GitHub Actions CI and
`scripts/check.sh` perform this step before analysis.

Because it is a separate package, its `package:app_lints/...` self-imports only resolve once
`dart pub get` has been run **inside `packages/app_lints`**, not just at the repository root. If you
ever run analysis outside of the CI/`scripts/check.sh` entry points and see `uri_does_not_exist`
errors scoped to `packages/app_lints`, run `(cd packages/app_lints && fvm dart pub get)` once and
retry.

### Developer Experience

- Local CI check script (`scripts/check.sh`) mirrors the main GitHub Actions validation pipeline:
  dependency installation for both the main app and `packages/app_lints`, format check, static
  analysis, custom lint analysis, tests with coverage, LCOV report validation, and staging flavor
  debug APK build —
  validates only and never rewrites source files
- Local coverage tooling (`scripts/coverage.sh`) runs `flutter test --coverage`, verifies that
  `coverage/lcov.info` was generated, and produces an HTML coverage report via `genhtml` (lcov) or
  `lcov-viewer` (npm) when available; the report opens automatically in the default browser unless
  `NO_OPEN=1` is set
- Coverage exclusions reported to Codecov are maintained centrally in `codecov.yml`. Locally,
  `coverage/lcov.info` stays unfiltered (used by `scripts/check.sh` and uploaded as-is to Codecov);
  `scripts/coverage.sh` additionally produces a filtered `coverage/lcov.filtered.info`, used only
  for the local HTML report, to exclude generated files (`*.g.dart`, `*.freezed.dart`,
  `firebase_options_*.dart`) from local viewing
- Auto-formatting script (`scripts/format.sh`) runs `dart format` and writes changes directly, kept
  as a separate command from `check.sh` so CI can never silently rewrite source code
- Pubspec dependency sorter (`scripts/quality/sort_pubspec_dependencies.py`) auto-fixes ordering in
  `dependencies`, `dev_dependencies`, and `dependency_overrides` across project `pubspec.yaml`
  files; the built-in `sort_pub_dependencies` analyzer lint remains the source of truth for
  validation
- Custom lint runner (`scripts/quality/analyze-dart.sh`) is the single entry point for the
  `packages/app_lints` rules, shared by the `pre-commit` hook (`--staged`), `scripts/check.sh` and
  CI. `scripts/quality/verify-lint-plugin.sh` first writes a temporary, git-ignored probe file that
  deliberately calls `debugPrint` and requires `avoid_debug_print` to be reported, so a silently
  broken plugin cannot produce a false green
- Environment health check script (`scripts/doctor.sh`) verifies required tooling (Git, Flutter,
  Dart), optional tooling (Java, FVM, gitleaks), `env/` configuration files, FVM version pinning,
  and installed Git hooks before development starts
- One-command onboarding script (`scripts/bootstrap.sh`) runs the environment check, installs
  Flutter dependencies, creates `env/dev.json` from the template if missing, and installs Git hooks
- Deterministic Android version code calculation (`scripts/compute_android_version.sh`) derives both
  `versionName` and `versionCode` from the git tag (e.g. `v1.0.8-rc.2` → version `1.0.8`, code
  `1000802`), shared by both `deploy-rc.yml` and `cd.yml` so RC and production builds never produce
  a lower version code than a previously distributed build
- Full-repository secret scan script (`scripts/secret-scan.sh`) runs `gitleaks detect` across the
  entire working tree and Git history, complementing the staged-only scan in the pre-commit hook
- Git hook automation (`scripts/setup-hooks.sh`) installs local quality gates in one command; hook
  templates live under `scripts/hooks/` and are copied into the repository's Git hooks directory
  (`.git/hooks/`; the script stops without overwriting anything if `core.hooksPath` is customized):
  - `pre-commit`: Dart format check, `flutter analyze`, custom lint analysis of the staged Dart
    files, and a staged-changes secret scan (
    uses [gitleaks](https://github.com/gitleaks/gitleaks) when available, falling back to a
    built-in regex scanner otherwise)
  - `commit-msg`: validates commit messages against
    the [Conventional Commits](https://www.conventionalcommits.org/) format; branch names follow
    the same `<type>/description` convention (
    see [Git Workflow & CI/CD](#git-workflow--cicd))
  - `pre-push`: runs `scripts/check.sh`, including tests with coverage and LCOV validation, before
    code is pushed
- Code generation script (`scripts/codegen.sh`) runs `build_runner` for Drift, Freezed, and Riverpod
  Generator in a single command
- Development runner (`scripts/run_dev.sh`) injects environment config via `--dart-define-from-file`
  using the `staging` flavor (`lib/main_staging.dart`) by default, matching how the Android project
  declares product flavors, and supports optional device targeting
- CI-only runtime configuration script (`scripts/create_runtime_env.sh`) combines GitHub Actions
  Environment Variables/Secrets into a transient `env/ci.json`, so the three deployment workflows
  build with `--dart-define-from-file` instead of scattered per-flag `--dart-define` values, keeping
  local and CI configuration on the same mechanism
- Release build script (`scripts/build_release.sh`) validates that `env/release.json` exists before
  producing the release APK, with clear setup instructions on failure
- Optional Flutter version pinning via [FVM](https://fvm.app/): a shared helper (`scripts/_fvm.sh`)
  is sourced by every script under `scripts/`, so they all automatically switch from `flutter`/
  `dart` to `fvm flutter`/`fvm dart` once `.fvmrc` is present
- Integration test runner (`scripts/integration_test.sh`) runs `integration_test/` on a connected
  device or emulator with the `staging` flavor; `DEVICE_ID`, `FLAVOR`, and `TARGET` (a single test
  file) are configurable through environment variables. It is deliberately **not** part of
  `scripts/check.sh` or the `pre-push` hook, so the everyday feedback loop stays fast
- CI emulator wrapper (`scripts/ci/run_emulator_tests.sh`) runs inside the emulator job: it waits for
  a full Android boot, disables auto-rotate, runs `scripts/integration_test.sh` once per requested
  rotation (`ROTATIONS`), and on failure saves `logcat`, a screenshot, and `dumpsys`/`getprop`
  snapshots to `build/ci-artifacts/<label>/`. Keeping this logic in a script (instead of the
  workflow's `script:` input, which is meant to be a single command) also makes it reproducible
  locally
- `Makefile` wraps the most common scripts (`make setup`, `make format`, `make check`,
  `make coverage`, `make integration-test`, `make secret-scan`, `make doctor`) for a shorter command
  surface

### Git Workflow & CI/CD

- Adopted a feature branch workflow with `develop`, `main`, and `release/*` protected branches
- Branch names are prefixed with the same type used in `commit-msg` (`feat/`, `fix/`, `chore/`,
  `docs/`, `refactor/`, `test/`, ...), e.g. `feat/supabase-auth-integration`,
  `fix/reminder-duplicate-schedule` — keeping branch names and commit types aligned makes it obvious
  what kind of change a branch introduces before opening the PR
- Enforced branch protection rules on `develop`, `main`, and `release/*`, blocking direct pushes and
  requiring Pull Requests with passing CI checks before merge
- Automated AI-assisted code review via CodeRabbit on every Pull Request to identify potential bugs,
  security concerns, maintainability issues, and consistency violations before merging
- Automated dependency updates via Dependabot for Flutter/Dart packages (`pub`) and GitHub Actions,
  with minor/patch updates grouped into a single PR, major version bumps deferred for manual review,
  and all updates gated behind the same required CI checks as manual PRs
  (security advisories always target `main` directly, per Dependabot's default behavior, while
  routine version updates target `develop`)
- Configured GitHub Actions CI for Pull Requests, including Dart format checks, static analysis,
  custom lint analysis, unit tests, and debug APK builds for both `staging` and `production` flavors
- Added a separate `Integration Test` workflow (`integration-test.yml`) that runs the integration
  tests on Android emulators in two tiers: a single **smoke** run (API 36, `pixel_6`) for pull
  requests to `main`/`develop`, and a sampled **compatibility matrix** (minSdk, production,
  small phone, tablet in both orientations) for pull requests to `release/**`, `release/**`
  pushes, the Mon/Wed/Fri schedule, and manual `full` dispatch — see
  [CI Compatibility Matrix](#ci-compatibility-matrix). Fork and Dependabot PRs cannot read the
  staging Firebase secret, so the job is skipped for them instead of failing. It is report-only for
  now: only the aggregate `Integration result` check should become required, and only after the
  flaky rate and runtime have been observed
- Configured merge requirements so CI checks must pass and branches must be up to date before
  merging
- Built a release flow using `release/x.x.x` branches, release-candidate and release version tags,
  automated release APK builds, and GitHub Releases — see [Release Process](#release-process)
- Added a Pull Request template to standardize change summaries, test plans, and related issue
  tracking
- Set up Android `staging` and `production` product flavors with separate application IDs, enabling
  both builds to be installed side by side on the same device
- Automated staging build distribution via Firebase App Distribution on every push to `develop`
- Automated Release Candidate build distribution via Firebase App Distribution on `v*.*.*-rc.*` tag
  pushes
- Separated RC distribution from official production release tags to prevent accidental production
  releases
- Android `versionCode` is deterministically derived from the release tag (
  `scripts/compute_android_version.sh`) rather than the CI workflow run number, ensuring RC and
  production builds always compare correctly for in-place upgrades regardless of which workflow
  produced them
- Restored per-flavor Firebase configuration files, service account credentials, and the Android
  signing keystore from GitHub Secrets in CI, keeping sensitive files out of the repository
- Client-safe runtime configuration (`SUPABASE_URL`, `SUPABASE_PUBLISHABLE_KEY`, `BACKEND_BASE_URL`)
  is sourced from GitHub Environment Variables (`staging` / `production`) rather than Secrets, since
  these values are embedded in the shipped APK and are not confidential; only genuinely sensitive
  values (`SENTRY_DSN`, keystore credentials, Firebase service account) remain in Secrets
- Organized per-flavor Firebase Dart configuration files under `lib/config/firebase/` for a cleaner
  project structure

### Observability and Analytics

- Integrated Sentry for production-style error tracking and performance monitoring
- Wrapped Sentry SDK behind a centralized `MonitoringService` to keep feature code decoupled from
  third-party observability SDKs
- Instrumented key business flows with performance transactions: audio guide download, offline Drift
  cache synchronization, and audio player initialization
- Captured contextual breadcrumbs and exception metadata to support debugging of user-facing
  failures
- HTTP request breadcrumbs, failed request capture, and network tracing via `sentry_dio` — the
  authenticated `backendDioProvider` client omits request headers from Talker/Sentry logging to
  avoid capturing the Supabase JWT
- GoRouter navigation breadcrumbs and navigation-related performance traces via
  `SentryNavigatorObserver`
- Integrated Firebase Analytics to track key user interactions and understand how users navigate the
  app
- Centralized all event logging behind `AnalyticsService` to keep feature code decoupled from the
  Firebase SDK
- Automatic screen view tracking via `FirebaseAnalyticsObserver` registered in GoRouter alongside
  Sentry
- Custom events covering tab selection, content detail views, audio guide download outcomes,
  playback lifecycle events, list filter usage, share actions, calendar additions, navigation
  requests, and reminder creation
- Playback analytics include play, pause, and complete events with playback duration and step count
  metadata
- Firebase configuration files are restored in CI via GitHub Secrets to avoid exposing app
  configuration files in the public repository
- All runtime configuration, including the Sentry DSN, is injected at build time via
  `--dart-define-from-file` (`env/dev.json` / `env/release.json` locally, a CI-generated `env/ci.json`
  in GitHub Actions); local environment files are excluded from version control

### Journey Reminder

- Set local reminders for activities and manage them in a personal journey list
- Persist reminder records in the local Drift database for offline access and state recovery
- Schedule offline-capable local notifications for upcoming activities
- Support preset reminder lead times (on time, 5 minutes, 15 minutes, 30 minutes, 1 hour, or 1 day
  before) and a custom duration input
- Validate activity date ranges to prevent reminders from being created after an event has ended
- Handle Android exact alarm restrictions by falling back to inexact scheduling when exact alarm
  permission is unavailable
- Restore scheduled notifications after device reboot through Android boot receiver configuration

### Onboarding Experience

- Animated splash screen with staggered logo drop, text fade, and map-themed background
- First-launch welcome page introducing core features with sequential entry animations
- Persist onboarding completion state locally via SharedPreferences
- GoRouter `refreshListenable` integration for declarative redirect after onboarding; auth state is
  only consulted for explicitly protected routes (see [Authentication & Profile](#authentication--profile))
- Returning users — signed in or as a guest — skip onboarding and navigate directly to the home
  screen; authentication is never required to reach it

### Nearby Recommendations

- Nearby attractions and audio guides on the home screen with distance labels and nearest-first
  sorting
- Distance filters for attractions, activities, and audio guides: 500m, 1km, 3km, 5km, and unlimited
- Fallback UI for denied permission, permanently denied permission, and disabled location services
- Distance calculations are performed locally using Drift-cached data
- No background location tracking or additional backend geo-query APIs are required

### Web Platform Support

- One codebase for Android, iOS and Flutter Web: standard `flutter build web` (no `--flavor`, no
  `--wasm`), served by Firebase Hosting with a single-page-app rewrite so deep links and refreshes
  resolve to `index.html`
- Platform differences are isolated behind `PlatformSupport` (`lib/core/platform/platform_support.dart`)
  and conditional imports; shared code never imports `dart:io` or uses `Platform.isXxx`, which throw
  in the browser
- Drift runs on SQLite compiled to WebAssembly (`sqlite3.wasm` + `drift_worker.js`), so the
  offline-first cache works in the browser too. The two runtime files are fetched at the versions
  locked in `pubspec.lock` by `scripts/fetch_web_sqlite_assets.sh` and are not committed
- The Taipei Travel Open API sends no CORS headers, so browsers cannot call it directly. Web builds
  go through a small allow-listed Cloudflare Worker proxy (see
  [Taipei API CORS Proxy](#taipei-api-cors-proxy)); Android and iOS keep calling the API directly
- Public network images share one policy, `appNetworkImageProvider`
  (`lib/core/image/app_network_image_provider.dart`). On Web it prefers decoded bytes and falls back
  to an HTML element when the host sends no CORS headers; on mobile it is a plain `NetworkImage`.
  HTTP URLs are promoted to HTTPS only for hosts known to support it
  (`PlatformSupport.webSafeUrl`). `AppCachedNetworkImage`, the nearby tiles and the HTML images in
  the activity detail page all use it. Web branches take an injectable `isWeb` (default `kIsWeb`),
  so they are covered by ordinary VM tests
- Mobile-only capabilities degrade safely instead of crashing on Web:

| Capability                | Android / iOS             | Web                                          |
|---------------------------|---------------------------|----------------------------------------------|
| Browse, offline cache     | Yes                       | Yes (Drift WASM)                             |
| Local notifications       | Yes                       | No-op service, no permission prompt          |
| Audio download            | Yes (local `.mp3`)        | Not available (no local file system)         |
| Step counting             | Android only              | No-op service                                |
| Network images            | Disk cache                | Decoded bytes first, HTML `<img>` fallback   |
| Remote audio streaming    | Yes                       | Follow-up stage                              |

#### Web rollout stages

Web support ships in small reviewed stages, each on its own branch and pull request into `develop`:

| Stage | Branch                           | Scope                                                                 |
|-------|----------------------------------|-----------------------------------------------------------------------|
| 1     | `feat/web-platform-bootstrap`    | App boots in the browser, Hosting preview, Taipei API CORS proxy      |
| 2     | `feat/web-media-support`         | Images, remote audio streaming, hide calendar / download actions      |
| 3     | `feat/web-responsive-routing`    | Responsive layout, deep link / refresh behavior, first-visit redirect |
| 4     | `ci/web-build-deployment`        | Web CI job, browser smoke test, automatic staging deploy              |
| 5     | `chore/web-production-readiness` | Production configuration, security checks, regression, go-live        |

---

## Tech Stack

- Clean Architecture  
  Layered software design (Independent domain logic, high testability, and strict separation of
  concerns)
- flutter_riverpod  
  Reactive state management & dependency injection (Compile-safe providers, automatic lifecycle
  management, and improved testability)
- Freezed  
  Code generation for immutable data models and sealed UI states (Eliminates hand-written
  `copyWith`, `==`, and `hashCode` boilerplate; keeps domain entities, API response models, and
  presentation states consistent and immutable)
- Dio  
  Robust HTTP client (Handles API communication, file downloading, and standardized request
  handling)
- supabase_flutter  
  Official Supabase client SDK (Handles email/password authentication, session persistence, and
  automatic token refresh; the current session's JWT is attached to Go backend requests via a
  dedicated Dio interceptor, kept separate from the Dio client used for the Taipei Travel Open API)
- audioplayers  
  Audio playback library (Manages local audio playback, playback state streams, and media controls)
- path_provider  
  File system utility (Provides application-specific directories for storing and retrieving
  downloaded `.mp3` files)
- cached_network_image + flutter_cache_manager  
  Network image caching (Replaces Image.network across all features, caches images to disk with a
  configurable stale period, applies pixel-ratio-aware memory decoding, and provides placeholder and
  error fallback widgets through a unified AppCachedNetworkImage component; on Web the same
  component switches to a plain `NetworkImage` with an HTML element fallback)
- Pigeon  
  Type-safe platform interop code generation (Bridges Flutter and native APIs with strongly typed
  messages, minimizes platform channel boilerplate, and improves maintainability for platform
  integration)
- Drift  
  Local persistence layer built on SQLite (Provides typed DAOs, reactive database streams, local
  caching, and offline browsing support)
- go_router  
  Declarative routing solution (Centralizes navigation logic, manages detail page routing via
  `extra` object passing, drives onboarding-aware and whitelist-based auth redirects, and improves
  maintainability across feature modules)
- sentry_flutter  
  Error and performance monitoring SDK (Captures unhandled exceptions, breadcrumbs, app start
  metrics, slow and frozen frames, and custom transactions for key business flows)
- sentry_dio  
  Official Dio integration for Sentry (Captures HTTP breadcrumbs, failed requests, and network
  tracing data with Sentry performance tracing support)
- firebase_core / firebase_analytics  
  Firebase initialization and user behavior tracking (Initializes Firebase through FlutterFire CLI
  configuration; tracks screen views, tab selections, content detail views, audio guide download
  outcomes, playback lifecycle events with duration and step count metadata, list filter usage,
  share and navigation actions, and reminder creation via a centralized `AnalyticsService`)
- flutter_local_notifications  
  Local notification scheduling (Schedules offline-capable activity reminders with timezone-aware
  delivery and Android alarm mode handling)
- timezone  
  Timezone-aware scheduling utility (Ensures reminder times are converted and scheduled consistently
  in the local timezone)
- permission_handler  
  Permission handling utility (Manages runtime permission requests for calendar write access when
  adding activity events to the native calendar)
- flutter_test  
  Official Flutter testing framework (Provides unit and widget testing utilities for validating
  business logic, UI behavior, and regression scenarios)
- integration_test  
  Official Flutter integration testing package (Runs the real app on a device or emulator to verify
  complete user journeys across routing, dependency injection, Drift, the file system, and the UI,
  with only external services faked)
- mocktail  
  Mock library for Dart unit testing (Stubs repository and data source dependencies to isolate
  domain and data layer logic; verifies interaction behavior with `verify` and `verifyNever` without
  code generation)
- very_good_analysis  
  Stricter Dart/Flutter static analysis baseline, replacing the default `flutter_lints` set (
  Enforced through the standard `flutter analyze` command in CI and the `pre-push` hook; generated
  files are excluded from analysis)
- analysis_server_plugin (`packages/app_lints`)  
  Project-owned Dart analyzer plugin that turns selected Clean Architecture dependency rules and
  team conventions into analyzer diagnostics, enforced through explicit-file `dart analyze` runs
  in the `pre-commit` hook, `pre-push` check script and CI
- shared_preferences  
  Lightweight local key-value storage (Persists onboarding completion state to control first-launch
  welcome flow and subsequent app startup routing)
- geolocator  
  Provides one-time foreground location retrieval and permission handling for nearby
  recommendations. Location is used only for local distance calculation against Drift-cached data,
  without background tracking or backend geo-query APIs.
- GitHub Actions  
  Pull Request validation, flavor-aware debug builds, release APK builds, and automated GitHub
  Releases
- Firebase App Distribution  
  Automated pre-release distribution for `staging` and Release Candidate builds via GitHub Actions
  and the Firebase CLI
- Flutter Web + Firebase Hosting  
  Browser build of the same app (Served from Firebase Hosting with an SPA rewrite and cache headers
  configured in `firebase.json`; preview channels are used for staging)
- drift (WASM) + sqlite3.wasm  
  Browser persistence for the offline-first cache (`drift_worker.js` and `sqlite3.wasm` are fetched
  by script at the versions pinned in `pubspec.lock`)
- Cloudflare Workers  
  Edge CORS proxy for the Taipei Travel Open API on Web (`infra/taipei-api-proxy`: fixed upstream,
  GET-only, origin and header allow-lists, redirect refusal, short edge caching)
- GitHub Branch Protection  
  Protected `develop`, `main`, and `release/*` branches with required PR checks before merge

---

## Environment

- Flutter SDK: `3.44.9`
- Dart SDK: `3.12.0`
- Flutter version pinning is optional via [FVM](https://fvm.app/).
  See [Local Development](#local-development) below.

### Runtime Configuration

The app reads the following values via `--dart-define` / `--dart-define-from-file` at build/run
time:

| Variable                   | Required | Notes                                                                                                    |
|-----------------------------|----------|------------------------------------------------------------------------------------------------------------|
| `SUPABASE_URL`              | Yes      | Your Supabase project URL                                                                                 |
| `SUPABASE_PUBLISHABLE_KEY`  | Yes      | Supabase publishable key. Safe to expose client-side by design — it is not a secret and relies on Supabase Row Level Security, not obscurity |
| `BACKEND_BASE_URL`          | Yes in CI / optional locally | CI (`scripts/create_runtime_env.sh`) requires this to be explicitly set — no silent fallback for staging/RC/production builds. Local `flutter run` without this key in `env/dev.json` falls back to `http://localhost:8080`. Use `http://10.0.2.2:8080` on the Android emulator to reach the host machine's backend; use your machine's LAN IP for physical device testing |
| `TAIPEI_API_BASE_URL`       | Web only | Base URL of the Taipei API CORS proxy, ending in `/open-api` (for example `https://<worker>.workers.dev/open-api`). Omit it on Android/iOS: the default is the official `https://www.travel.taipei/open-api`. Validate Web deploy settings with `python scripts/validate_web_env.py env/web-staging.json` |
| `SENTRY_DSN`                | No       | Existing Sentry configuration                                                                              |

Values that must **never** be embedded in the Flutter app: the Supabase `service_role` / `secret`
key, and any backend-only JWT signing material. Those stay server-side in the
[travel-audio-guide-go](https://github.com/tenSunFree/travel-audio-guide-go) backend only.

If you use `env/dev.json` (see [Local Development](#local-development)), add the variables above to
your local copy; `env/example.json` should list them (without real values) so new contributors know
what to fill in.

In CI, the same variables are sourced from GitHub Environment **Variables** (`staging` and
`production` environments) — not Secrets, since `SUPABASE_URL` / `SUPABASE_PUBLISHABLE_KEY` /
`BACKEND_BASE_URL` are all client-exposed by design. `scripts/create_runtime_env.sh` combines them
into a transient `env/ci.json`, consumed the same way as local `env/dev.json` / `env/release.json`
via `--dart-define-from-file`, so local and CI runtime configuration share one mechanism.

---

## Local Development

After cloning the repository, run one command to set up everything:

```bash
bash scripts/bootstrap.sh
```

This checks your local environment, installs Flutter dependencies, creates `env/dev.json` from
`env/example.json` if missing, and installs Git hooks.

### Useful commands

```bash
bash scripts/format.sh       # auto-format Dart files (modifies files)
bash scripts/check.sh        # local CI checks with coverage validation — never modifies files
bash scripts/quality/analyze-dart.sh  # custom lint rules on all tracked Dart files (explicit paths)
bash scripts/coverage.sh     # generate coverage + local HTML report when tooling is available
bash scripts/integration_test.sh  # run integration tests on a connected device/emulator (slow)
bash scripts/secret-scan.sh  # full repo + git-history secret scan
bash scripts/doctor.sh       # check local environment
python scripts/quality/sort_pubspec_dependencies.py            # auto-fix pubspec.yaml dependency ordering
python scripts/quality/sort_pubspec_dependencies.py --dry-run  # preview pubspec.yaml sorting
```

Or via `Makefile`:

```bash
make setup
make format
make check
make coverage
make integration-test
make secret-scan
make doctor
```

### Static Analysis

This project uses [`very_good_analysis`](https://pub.dev/packages/very_good_analysis) as its lint
baseline (`analysis_options.yaml`), replacing the default `flutter_lints` set that ships with new
Flutter projects.

The project-local `packages/app_lints` Dart Analyzer Plugin participates in the same analyzer
pipeline for project-specific architecture and convention diagnostics.

```bash
flutter analyze                        # very_good_analysis baseline
bash scripts/quality/analyze-dart.sh   # custom app_lints rules (explicit file paths)
```

- Generated files (`*.g.dart`, `*.freezed.dart`, per-flavor Firebase config under
  `lib/config/firebase/`) are excluded from analysis
- A small set of rules are temporarily relaxed while the codebase catches up with the stricter
  baseline (see comments in `analysis_options.yaml`); new code is still expected to stay clean
- `flutter analyze` (and directory-wide `dart analyze`) can pass silently without reporting the
  `app_lints` diagnostics, while analyzing explicit file paths reports them reliably.
  `scripts/quality/analyze-dart.sh` therefore runs `dart analyze --fatal-infos` on every tracked
  Dart file under `lib`, `test`, `integration_test` and `pigeons` (generated files and per-flavor
  Firebase options excluded)
- Before trusting a clean result, `scripts/quality/verify-lint-plugin.sh` creates a temporary probe
  (`lib/app_lints_smoke_probe.dart`, git-ignored, never overwrites an existing file, removed on exit)
  that deliberately calls `debugPrint`, and requires `avoid_debug_print` to be reported. If it is
  not, the check fails instead of passing silently; try
  `(cd packages/app_lints && fvm dart pub get)` and re-run
- `bash scripts/quality/analyze-dart.sh --staged` is what the `pre-commit` hook runs: it analyzes
  the staged Dart files, escalates to the full analysis when the lint plugin, `analysis_options.yaml`
  or dependencies are staged, and refuses files that also have unstaged edits (the analyzer reads
  the working tree, not the index)
- The same script runs in CI right after the `Static analysis` step of `ci.yml`, `cd.yml`,
  `deploy-rc.yml` and `deploy-staging.yml`
- Because `packages/app_lints` is a standalone Dart package, its dependencies are resolved
  separately with `dart pub get`; this is handled automatically by GitHub Actions CI and
  `scripts/check.sh` — if you ever see `uri_does_not_exist` errors scoped to `packages/app_lints`,
  run `(cd packages/app_lints && fvm dart pub get)` once
- After changing `analysis_options.yaml` or `packages/app_lints`, restart the Dart Analysis Server
  if IDE diagnostics appear stale; command-line analysis can be rerun directly with
  `flutter analyze` and `bash scripts/quality/analyze-dart.sh`

### Integration Tests

The `integration_test/` suite runs the real app on a connected Android device or emulator. It is
kept separate from `make check` because it builds and installs an APK, which is slow.

```bash
# 1. Start an emulator or connect a device, then find its id
flutter devices

# 2. Run every integration test
DEVICE_ID=<device-id> make integration-test

# Run a single journey
TARGET=integration_test/browse_flow_test.dart DEVICE_ID=<device-id> make integration-test
```

Prerequisites and behavior:

- `android/app/src/staging/google-services.json` must exist, because the staging flavor cannot be
  built without it (the script checks and fails early with a clear message). No `env/*.json` runtime
  secrets are required: the tests never initialize Supabase, Firebase, or Sentry
- Tests pump the real `TravelAudioGuideApp` through `integration_test/helpers/test_app.dart` instead
  of `bootstrap()`, replacing only external boundaries with fakes from
  `integration_test/helpers/fakes.dart`
- `pumpUntilFound` / `pumpUntilGone` (`helpers/pump_until.dart`) are used instead of
  `pumpAndSettle()`, because the splash animation and skeleton loaders animate indefinitely
- The audio journey writes a real file to the app documents directory and removes only that one
  file before and after the test, so other downloads on the device are never touched
- Large `[exception] sync failed` logs in the offline tests are expected: the fake API is
  deliberately offline to verify that cached data stays visible

CI runs the same suite in `.github/workflows/integration-test.yml` (see
[Git Workflow & CI/CD](#git-workflow--cicd)).

#### CI Compatibility Matrix

A `plan` job picks the suite from the trigger, so setup steps (Java, Flutter, KVM, AVD cache) are
maintained once:

| Trigger                                                                   | Suite                           |
|---------------------------------------------------------------------------|---------------------------------|
| Pull request → `main` / `develop`                                         | Smoke                           |
| Pull request → `release/**`, push → `release/**`, scheduled Mon/Wed/Fri (default branch) | Full compatibility matrix       |
| Manual (`workflow_dispatch`)                                              | `smoke` or `full` (selectable)  |

The full matrix samples each axis independently — it is deliberately **not** API × device ×
orientation (3 × 3 × 2 = 18 runs):

| Config        | API | Profile        | Rotations           | Purpose                              |
|---------------|-----|----------------|---------------------|--------------------------------------|
| `min-api`     | 26  | `pixel_6`      | natural             | `minSdk` (Health Connect needs 26)   |
| `production`  | 36  | `pixel_6`      | natural             | Production baseline (Play target)    |
| `small-phone` | 36  | `Nexus 5`      | natural             | Small-screen layout / overflow       |
| `tablet`      | 36  | `pixel_tablet` | natural + 90°       | Large-screen layout in both orientations |

The scheduled run uses `cron: '0 18 * * 0,2,4'` (UTC), which is 02:00 Taiwan time on Monday, Wednesday and Friday. GitHub runs scheduled workflows against the default branch.

That is 4 emulator configurations and 5 suite runs. Notes:

- Keep the `min-api` entry in sync with `minSdk` in `android/app/build.gradle.kts`
- API 37 (Android 17) is not in the matrix yet: the emulator action's `sdkmanager` could not find
  the `platforms;android-37` package on the runner. Add a `latest` entry back once the correct
  package id has been confirmed with `sdkmanager --list`
- A tablet's natural orientation is landscape and a phone's is portrait, so `0 1` covers both
  orientations on any profile
- The emulator API level is not the app's `targetSdk`; the latter comes from
  `flutter.targetSdkVersion`
- Orientation is runtime state, so it is not part of the AVD cache key; AVD snapshots are cached per
  API + profile
- On failure, each job uploads `build/ci-artifacts/<config>-api<N>/` (logcat, screenshot, window and
  activity dumps, device properties) as a workflow artifact, retained for 7 days
- The workflow is report-only for now. When it becomes a branch-protection requirement, require only
  the aggregate **`Integration result`** check (not the individual matrix jobs) and remove
  `paths-ignore` from the workflow, otherwise a skipped workflow leaves the required check pending

To trigger the full matrix manually: **Actions → Integration Test → Run workflow → suite: `full`**.
To reproduce a CI run against a local emulator:

```bash
DEVICE_ID=emulator-5554 ROTATIONS="0 1" LABEL=local bash scripts/ci/run_emulator_tests.sh
```

### Local Coverage Report

Run the coverage helper to generate an LCOV report and inspect coverage locally:

```bash
make coverage
```

or:

```bash
bash scripts/coverage.sh
```

The script:

- Runs `flutter test --coverage`
- Verifies that `coverage/lcov.info` was generated and contains source records
- Filters out generated files (`*.g.dart`, `*.freezed.dart`, `firebase_options_*.dart`) into
  `coverage/lcov.filtered.info`, for local HTML viewing only
- Generates `coverage/html/index.html` from the filtered report using `genhtml` (lcov) when
  available
- Falls back to `lcov-viewer` when `genhtml` is not installed
- Opens the HTML report automatically in the default browser

To generate the report without opening the browser:

```bash
NO_OPEN=1 make coverage
```

`coverage/lcov.info` itself stays unfiltered — it's what `scripts/check.sh` validates and what gets
uploaded to Codecov. `codecov.yml` remains the single source of truth for exclusions reported on the
Codecov dashboard; the local filtering only affects what you see in the local HTML report.

> `scripts/check.sh` already runs the test suite with coverage and validates the generated LCOV
> report during pre-push checks. `scripts/coverage.sh` is intended for interactive local coverage
> inspection and is not called by the pre-push hook, avoiding a duplicate full test run.

### Formatting Policy

- `format.sh` modifies files — run it locally whenever you want to auto-fix formatting
- `check.sh` only validates and never modifies files — used in `pre-push` and CI

This mirrors how CI should behave: CI passes or fails, it never silently rewrites source code.

### Line Endings

This repository includes a `.gitattributes` configuration that enforces LF line endings for shell
scripts, Git hook scripts, and the `Makefile`, regardless of the local Git `core.autocrlf` setting.

This keeps executable scripts consistent across operating systems and prevents Bash failures caused
by CRLF line endings, such as:

```text
scripts/_fvm.sh: line 17: $'\r': command not found
```

This is especially useful when the repository is checked out or edited in Windows environments while
scripts are executed through Bash, Git Bash, WSL, macOS, or Linux.

### Git Hooks

Hook templates live under `scripts/hooks/` and are installed into `.git/hooks/` with:

```bash
bash scripts/setup-hooks.sh
```

Hooks are copied, not symlinked: rerun the command after pulling changes to `scripts/hooks/`.

Installed hooks:

**`pre-commit`**

Runs these checks before every commit (the analysis steps can take a while on a cold cache):

- Dart format validation for `lib`, `test`, `integration_test`, and `pigeons`
- `flutter analyze` static analysis
- Custom lint analysis (`scripts/quality/analyze-dart.sh --staged`), which first proves the
  `app_lints` plugin is active and then analyzes the staged Dart files as explicit paths
- Secret scan on staged changes:
  - Uses `gitleaks` when it is installed
  - Falls back to a lightweight built-in regex-based scanner with a warning when `gitleaks` is not
    available

The regex-based fallback is intended as a basic local guard. For stronger secret detection, install
`gitleaks`.

**`commit-msg`**

Validates commit messages against the [Conventional Commits](https://www.conventionalcommits.org/)
format (`feat:`, `fix:`, `docs:`, `refactor:`, ...), so history stays readable and changelogs can be
generated automatically.

Merge and revert commits are exempt.

**`pre-push`**

Runs the local check script before every push:

```bash
bash scripts/check.sh
```

The local check script validates:

- Dependency installation / resolution (main app and `packages/app_lints`)
- Dart format validation
- Static analysis
- Custom lint analysis
- Unit tests
- Staging flavor debug APK build

This mirrors the main GitHub Actions CI checks locally, so common issues can be caught before
pushing. Integration tests are not included here because they need a device or emulator and are
slow; run them with `make integration-test` (see [Integration Tests](#integration-tests)).

Bypass any hook (not recommended): `git commit --no-verify` / `git push --no-verify`.

**Optional: Install `gitleaks`**

For stronger local secret detection:

```bash
brew install gitleaks                         # macOS
winget install --id Gitleaks.Gitleaks -e      # Windows
```

If you already use Scoop on Windows:

```bash
scoop install gitleaks
```

### Flutter Version Pinning (FVM)

This project can optionally pin its Flutter version with [FVM](https://fvm.app/) to keep local dev,
teammates, and CI on the same version:

```bash
dart pub global activate fvm
fvm install <version>      # e.g. the version matching pubspec.yaml's sdk constraint
fvm use <version> --pin    # creates .fvmrc
```

Once `.fvmrc` exists and `fvm` is installed, every script under `scripts/` automatically switches
from `flutter`/`dart` to `fvm flutter`/`fvm dart` (see `scripts/_fvm.sh`). No other configuration is
needed.

### Release Process

A release goes through a release branch and a release candidate (RC) before it reaches `main`:

1. Run `git fetch origin` first (the checks below read local remote-tracking refs), then make sure
   `main` has nothing `develop` lacks (`git log origin/develop..origin/main` prints nothing). Cut
   `release/x.y.z` from the fetched `origin/develop`.
2. Release branches are protected, so put the version bump (`pubspec.yaml`) and the `CHANGELOG.md`
   entry on a `chore/prepare-release-x.y.z` branch and merge it into `release/x.y.z` through a pull
   request. The changelog heading must be `## vX.Y.Z - YYYY-MM-DD`: `cd.yml` builds the GitHub
   Release notes by matching the `vX.Y.Z` heading.
3. The full emulator compatibility matrix (`Integration Test`) runs on every push and pull request
   to `release/**`. It is not a required check yet, so look at the result yourself, and wait for the
   run triggered by the final merge before tagging.
4. Tag the release branch HEAD as `vX.Y.Z-rc.N`. `deploy-rc.yml` builds the production-flavor APK and
   distributes it through Firebase App Distribution for on-device verification. If an RC needs a
   fix, merge it into the release branch and tag the next RC; published tags are never moved or
   deleted.
5. Fetch again and check that `main` has nothing the release branch lacks
   (`git log origin/release/x.y.z..origin/main` prints nothing), open a pull request from
   `release/x.y.z` to `main`, and merge it with a merge commit (not squash).
6. Tag the resulting merge commit on `main` as `vX.Y.Z`. `cd.yml` builds the signed production APK
   and publishes the GitHub Release with the matching CHANGELOG section.
7. Open a pull request from `main` back into `develop`, so the version bump and the release merge
   commit return to `develop`.

`versionName` and `versionCode` come from the tag, not from `pubspec.yaml`
(`scripts/compute_android_version.sh`): `versionCode = major × 1,000,000 + minor × 10,000 +
patch × 100 + sequence`, where the sequence is the RC number (1–98) for RC tags and 99 for the final
release. For example `v1.1.1-rc.1` → `1010101` and `v1.1.1` → `1010199`, so a final release always
sorts above its own RCs and a newer version never gets a smaller code. Keep the `x.y.z` part of the
`version:` line in `pubspec.yaml` in sync with the tag by hand; the `+build` number there is not used
by CI builds, which take the build number from the tag.

---

## Flutter Web

The Web build uses the same entrypoints as mobile (`lib/main_staging.dart`, `lib/main_production.dart`)
but a standard build: there is no `--flavor` on Web, and `--wasm` is not used.

### One-time setup

1. Fetch the Drift runtime files (git-ignored, versions come from `pubspec.lock`; rerun after
   upgrading `drift` or `sqlite3`):

   ```bash
   bash scripts/fetch_web_sqlite_assets.sh
   ```

2. Add a Web app to the Firebase project and merge its options into the git-ignored
   `lib/config/firebase/firebase_options_<flavor>.dart`. Generate a Web-only file first, so the
   existing Android/iOS options are not overwritten:

   ```powershell
   flutterfire configure --project=travel-audio-guide-flutter --platforms=web --out=lib/config/firebase/firebase_options_web_generated.dart
   ```

   Then copy its `web` `FirebaseOptions` and the `if (kIsWeb) return web;` branch into the real
   options file. Without a Web config, a browser build throws `UnsupportedError` at startup.

3. Create `env/web-staging.json` from `env/web-staging.example.json`. It is git-ignored; never commit
   it.

### Run locally

Start the CORS proxy in a second terminal (see [Taipei API CORS Proxy](#taipei-api-cors-proxy)),
then run the app on a fixed port:

```powershell
cd infra/taipei-api-proxy
npx wrangler dev --env dev --port 8787
```

```powershell
fvm flutter run -d chrome --web-port 5555 -t lib/main_staging.dart `
  --dart-define-from-file=env/dev.json `
  --dart-define=TAIPEI_API_BASE_URL=http://127.0.0.1:8787/open-api
```

In Chrome DevTools → Network, API requests should go to `127.0.0.1:8787`, not `travel.taipei`.

### Build and deploy a preview

```powershell
bash scripts/fetch_web_sqlite_assets.sh
python scripts/validate_web_env.py env/web-staging.json
fvm flutter build web --release -t lib/main_staging.dart --dart-define-from-file=env/web-staging.json
firebase hosting:channel:deploy staging --expires 30d
```

Preview channel URLs look like `https://<site>--staging-<hash>.web.app`. `firebase.json` rewrites
every path to `/index.html`, serves `.wasm` as `application/wasm`, and disables caching for the app
shell, the service worker and the Drift worker so a new deploy is picked up. Production deployment
is a separate, deliberate step (see the rollout stages above).

For Supabase Auth, add each Web origin (the Hosting domains
and, for local runs, `http://localhost:5555`) to the redirect URL allow-list in the Supabase
dashboard.

### Taipei API CORS Proxy

`infra/taipei-api-proxy` is a Cloudflare Worker that lets the browser read the Taipei Travel Open API.
It is a narrow adapter, not a general proxy:

- Fixed upstream `https://www.travel.taipei`; only `GET /open-api/*` is forwarded, and the target is
  never taken from a query parameter
- Browser origins are allow-listed (production Hosting domains, the `staging` preview channel, and
  `localhost` only in the local `dev` environment); requests without an allowed `Origin` get `403`
- Preflight (`OPTIONS`) accepts only `GET` and an explicit header allow-list (`accept`,
  `content-type`, and the Sentry/W3C trace headers that Dio adds); cookies, `Authorization` and other
  client headers are never forwarded
- Upstream redirects and failures are turned into `502` / `no-store` responses; successful
  responses are cached at the edge for a short time
- The upstream's firewall rejects requests with no `User-Agent`, so the Worker sends a fixed,
  descriptive one (`TravelAudioGuideWebProxy/1.0`)

CORS is not authentication: any non-browser client can spoof `Origin`. Use Cloudflare rate limiting /
WAF rules and monitor usage on the public Worker.

```powershell
cd infra/taipei-api-proxy
npm ci          # Node.js 22.12+ (required by Wrangler)
npm test        # unit tests, no network required
npx wrangler login
npx wrangler deploy
```

Use the exact `https://....workers.dev` URL that Wrangler prints, append `/open-api`, and put it in
`TAIPEI_API_BASE_URL`. Never deploy the `dev` environment publicly. See
[`infra/taipei-api-proxy/README.md`](./infra/taipei-api-proxy/README.md) for verification commands.

### Known limitations (Web)

These are tracked in the rollout stages above: remote audio playback, hiding the calendar and
download actions, responsive layout, and first-visit deep links. Local notifications, audio download
and step counting are mobile-only and are no-ops in the browser.

Web images have no disk cache manager (the browser cache is used). When a host sends no CORS headers
the image is shown through an HTML element, which the browser may log as a CORS error in the console
even though the image displays. This fallback does not fix Mixed Content (plain HTTP images on an
HTTPS page) or `403` responses from the image host.

---

## Credits

This project is created for independent learning and demonstration purposes.
Special thanks to the original author for their open-source contribution.

---

## Notes

Image resources are for learning and purposes only. Please do not use them for commercial purposes.

If there is any infringement, please contact me for removal. Thank you.

---

## License

This repository is intended for learning and demonstration.

If you plan to open-source it, please choose a license and confirm third-party asset usage rights.

---

## Project Structure

> This is an architectural overview, not an exhaustive file listing. Most features follow the same
> `data / di / domain / presentation` layering shown for `activity`, and shared cross-feature
> capabilities live in `lib/core/`. Generated files (`*.g.dart`, `*.freezed.dart`) and git-ignored
> environment files are not expanded here. Run `tree -L 4 --gitignore lib test` locally for the full,
> up-to-date tree.

```text
travel-audio-guide-flutter
├─ .github
│  ├─ workflows
│  │  ├─ ci.yml                         # Format, analyze, custom lints, test with coverage, debug APK builds
│  │  ├─ integration-test.yml           # Android emulator smoke / compatibility matrix
│  │  ├─ deploy-staging.yml             # Staging build → Firebase App Distribution (develop)
│  │  ├─ deploy-rc.yml                  # RC build → Firebase App Distribution (v*.*.*-rc.*)
│  │  ├─ cd.yml                         # Production APK + GitHub Release (v*.*.*)
│  │  └─ dependabot-auto-merge.yml      # Dependabot automation
│  ├─ dependabot.yml
│  └─ pull_request_template.md
├─ android
│  └─ app
│     ├─ build.gradle.kts               # Flavors (staging / production), signing, minSdk
│     └─ src
│        ├─ debug / profile             # Build-type manifests
│        └─ main
│           ├─ AndroidManifest.xml
│           ├─ res
│           └─ kotlin/com/tensunfree/flutter_travel_audio_guide/flutter_travel_audio_guide
│              ├─ HealthConnectApi.g.kt        # Pigeon-generated native API
│              ├─ HealthConnectManager.kt
│              ├─ MainActivity.kt
│              └─ StepSensorManager.kt
├─ ios                                  # Standard Flutter iOS runner
├─ infra
│  └─ taipei-api-proxy                  # Cloudflare Worker: CORS proxy for the Taipei API (Web only)
│     ├─ worker.js
│     ├─ wrangler.toml
│     └─ test                           # node --test unit tests
├─ lib
│  ├─ app.dart
│  ├─ bootstrap.dart
│  ├─ main.dart
│  ├─ main_staging.dart
│  ├─ main_production.dart
│  ├─ config
│  │  └─ firebase                   # Per-flavor FlutterFire options (git-ignored; see below)
│  │     ├─ firebase_options_staging.dart
│  │     └─ firebase_options_production.dart
│  ├─ core                          # Cross-feature shared capabilities
│  │  ├─ analytics                  # AnalyticsService (Firebase wrapper)
│  │  ├─ constants                  # API constants (Taipei Travel Open API + Go backend), app colors
│  │  ├─ database                   # Drift AppDatabase, DAOs, tables
│  │  ├─ debug                      # Debug-only app options
│  │  ├─ error                      # Shared exception types
│  │  ├─ feature_flags              # Compile-time switches (FeatureFlags.accountEntry, ...)
│  │  ├─ image                      # Cached network image manager, appNetworkImageProvider (Web policy)
│  │  ├─ monitoring                 # MonitoringService (Sentry wrapper)
│  │  ├─ nearby                     # Location controller, nearby models/utils
│  │  ├─ network                    # Dio clients, Supabase JWT auth interceptor, log filter
│  │  ├─ platform                   # PlatformSupport: web / mobile capability flags
│  │  ├─ preferences                # SharedPreferences provider
│  │  ├─ router                     # GoRouter config + route loaders (onboarding redirect; guest-first,
│  │  │                             # whitelist-based auth redirect via protectedPaths)
│  │  ├─ sync                       # Cross-feature Drift sync service
│  │  ├─ theme                      # AppTheme
│  │  ├─ utils                      # AppLogger, in-app log viewer
│  │  └─ widgets                    # Shared widgets (app bar, image, skeleton...)
│  └─ features
│     ├─ activity                   # Full data/di/domain/presentation layering
│     │  ├─ data
│     │  │  ├─ datasources
│     │  │  ├─ models
│     │  │  └─ repositories
│     │  ├─ di
│     │  ├─ domain
│     │  │  ├─ entities
│     │  │  ├─ repositories
│     │  │  └─ usecases
│     │  └─ presentation
│     │     ├─ controllers
│     │     ├─ enums
│     │     ├─ pages
│     │     └─ widgets
│     ├─ attraction                 # Same layering as activity
│     ├─ audio_guide                # Same layering, plus data/services and domain/services for playback
│     ├─ auth                       # Supabase email/password auth, session state
│     │  ├─ data
│     │  │  ├─ datasources          # SupabaseAuthDataSource
│     │  │  └─ repositories
│     │  ├─ di                      # authRepositoryProvider, authStateChangesProvider, isSignedInProvider
│     │  ├─ domain
│     │  │  ├─ entities             # AppUser
│     │  │  └─ repositories
│     │  └─ presentation
│     │     ├─ controllers          # LoginController
│     │     └─ pages                # LoginPage (optional feature page, not the app entrance)
│     ├─ home                       # Full layering: home feed + nearby recommendations
│     ├─ onboarding                 # Splash → welcome → home (guest-first) flow
│     ├─ profile                    # Calls Go backend GET/PUT /api/v1/me
│     │  ├─ data
│     │  │  ├─ datasources
│     │  │  ├─ models               # ProfileModel
│     │  │  └─ repositories
│     │  ├─ di                      # profileRepositoryProvider (backendDioProvider-backed)
│     │  ├─ domain
│     │  │  ├─ entities             # Profile
│     │  │  └─ repositories
│     │  └─ presentation
│     │     └─ controllers          # ProfileController (AsyncNotifier)
│     ├─ reminder                   # Journey reminders, local notifications; MyJourney hosts the
│     │                             # account entry point into LoginPage (hidden by FeatureFlags.accountEntry)
│     ├─ splash                     # Animated splash screen widgets
│     └─ step_tracking              # Android step sensor integration (Pigeon-based)
├─ packages
│  └─ app_lints                     # Project-local Dart Analyzer Plugin
│     ├─ analysis_options.yaml      # Static-analysis config for the plugin package
│     ├─ pubspec.yaml
│     └─ lib
│        ├─ main.dart               # Plugin entry point and rule registration
│        └─ src
│           ├─ path_utils.dart      # Shared path / feature helpers
│           ├─ architecture         # Architecture dependency diagnostics
│           └─ conventions          # Naming and logging diagnostics
├─ pigeons
│  └─ health_connect_api.dart       # Source definition for Pigeon code generation
├─ scripts
│  ├─ ci
│  │  └─ run_emulator_tests.sh          # CI-only: boot wait, rotation loop, failure diagnostics
│  ├─ hooks
│  │  ├─ commit-msg
│  │  ├─ pre-commit
│  │  └─ pre-push
│  ├─ quality
│  │  ├─ analyze-dart.sh                # Custom lint runner: explicit-file dart analyze (all / --staged)
│  │  ├─ verify-lint-plugin.sh          # Negative probe: proves app_lints reports avoid_debug_print
│  │  └─ sort_pubspec_dependencies.py   # Auto-fixes pubspec.yaml dependency ordering
│  ├─ _fvm.sh
│  ├─ bootstrap.sh
│  ├─ build_release.sh
│  ├─ check.sh
│  ├─ codegen.sh
│  ├─ compute_android_version.sh        # Tag → Android versionName / versionCode
│  ├─ coverage.sh                       # LCOV + local HTML coverage report
│  ├─ create_runtime_env.sh             # CI-only: builds env/ci.json from GitHub vars/secrets
│  ├─ doctor.sh
│  ├─ fetch_web_sqlite_assets.sh        # Downloads sqlite3.wasm + drift_worker.js into web/
│  ├─ format.sh
│  ├─ integration_test.sh               # Runs integration_test/ on a device/emulator (not in check.sh)
│  ├─ release.sh
│  ├─ run_dev.sh
│  ├─ secret-scan.sh
│  ├─ setup-hooks.sh
│  └─ validate_web_env.py               # Validates Web Dart defines (no values are logged)
├─ test
│  ├─ app
│  │  └─ app_smoke_test.dart
│  ├─ core                          # Mirrors lib/core/ (analytics, constants, database, nearby, network,
│  │                                # preferences, router, sync, widgets)
│  ├─ features                      # Mirrors lib/features/, one subtree per feature
│  │  ├─ activity
│  │  ├─ attraction
│  │  ├─ audio_guide
│  │  ├─ auth
│  │  ├─ home
│  │  ├─ onboarding
│  │  ├─ profile
│  │  ├─ reminder
│  │  ├─ splash
│  │  └─ step_tracking
│  ├─ test_helpers                  # Shared fixtures, fakes, in-memory DB setup
│  └─ flutter_test_config.dart
├─ integration_test                 # App-level tests run on a device/emulator (hermetic)
│  ├─ helpers
│  │  ├─ fakes.dart                 # Fake HTTP adapter, auth, playback, notifications, analytics
│  │  ├─ fixtures.dart              # Test-only attraction / audio guide fixture data
│  │  ├─ pump_until.dart            # pumpUntilFound / pumpUntilGone (replaces pumpAndSettle)
│  │  └─ test_app.dart              # pumpTestApp(): real app + hermetic provider overrides
│  ├─ browse_flow_test.dart         # Splash → welcome → home → attraction list → detail
│  ├─ offline_flow_test.dart        # Cached Drift data survives API failure
│  ├─ audio_flow_test.dart          # Download → file write → play → pause
│  └─ auth_flow_test.dart           # Optional login → logout back to guest (flag enabled in-test)
├─ env
│  ├─ example.json                  # Runtime configuration template
│  └─ web-staging.example.json      # Web deploy configuration template
├─ web                              # Flutter Web shell (index.html, manifest, icons)
├─ .fvmrc                           # Optional Flutter version pin
├─ .gitattributes                   # Line-ending policy
├─ analysis_options.yaml            # very_good_analysis + app_lints
├─ CHANGELOG.md
├─ codecov.yml
├─ firebase.json                    # Firebase config + Hosting (SPA rewrite, cache headers)
├─ Makefile
├─ pubspec.lock
├─ pubspec.yaml
└─ README.md
```

### Generated and Environment-Specific Files

These files are needed to build or run the app but are intentionally **not committed** (see
`.gitignore`). They are created locally or restored from GitHub Secrets / Variables in CI:

```text
lib/config/firebase/firebase_options_staging.dart
lib/config/firebase/firebase_options_production.dart
android/app/src/staging/google-services.json
android/app/src/production/google-services.json
env/dev.json  env/release.json  env/ci.json  env/web-staging.json
web/sqlite3.wasm  web/drift_worker.js                  # recreate with scripts/fetch_web_sqlite_assets.sh
lib/config/firebase/firebase_options_web_generated.dart  # Web-only FlutterFire output, merged by hand
android/key.properties
android/app/*.jks  android/app/*.keystore
```

Generated sources are committed where the project needs them, but are not hand-written application
logic: `*.g.dart`, `*.freezed.dart`, `HealthConnectApi.g.kt`, and
`lib/features/step_tracking/data/health_connect_api.g.dart`.

### Architecture at a Glance

```text
Presentation ───────▶ Domain ◀─────── Data
pages, controllers,   entities,       models, data sources,
widgets               repository      repository implementations,
                      interfaces,     platform services
                      use cases
```

Dependencies point inward: presentation and data both depend on domain abstractions, never the other
way round (enforced by the `avoid_domain_data_import` and `avoid_presentation_data_import` rules in
`packages/app_lints`). Dependency injection (`di/` Riverpod providers) wires the concrete data
implementations to those abstractions.

Data comes from these sources:

- Remote: Taipei Travel Open API (through the CORS proxy on Web), Supabase Auth, and the Go backend
  (`/api/v1/me`)
- Local: Drift / SQLite, SharedPreferences, downloaded audio files, and Android native services
  (step sensor, Health Connect)

Feature modules own their business logic, while `lib/core/` holds infrastructure shared across
features.