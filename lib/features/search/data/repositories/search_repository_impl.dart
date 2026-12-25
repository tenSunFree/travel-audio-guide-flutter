import 'dart:convert';

import 'package:flutter_travel_audio_guide/core/database/app_database.dart';
import 'package:flutter_travel_audio_guide/core/sync/app_sync_service.dart';
import 'package:flutter_travel_audio_guide/features/search/domain/entities/search_entities.dart';
import 'package:flutter_travel_audio_guide/features/search/domain/repositories/search_repository.dart';
import 'package:flutter_travel_audio_guide/features/search/domain/services/search_normalizer.dart';

/// Reads the synced Drift tables (the same ones the list pages use) so that
/// search covers the COMPLETE data set, not just the page currently loaded.
class SearchRepositoryImpl implements SearchRepository {
  SearchRepositoryImpl(this._db);

  final AppDatabase _db;

  @override
  Stream<SearchCorpus> watchCorpus() {
    // Drift owns subscription disposal; asyncMap serializes snapshot loads.
    return _db
        .customSelect(
          'SELECT 1',
          readsFrom: {
            _db.attractionTable,
            _db.activityTable,
            _db.audioGuideTable,
            _db.syncMetaTable,
          },
        )
        .watch()
        .asyncMap((_) => _db.transaction(_load));
  }

  Future<SearchCorpus> _load() async {
    final attractions = await _db.attractionDao.getAll();
    final activities = await _db.activityDao.getAll();
    final guides = await _db.audioGuideDao.getAll();
    final attractionSync = await _db.syncMetaDao.getLastSyncedAt(
      SyncTarget.attractions.metaKey,
    );
    final activitySync = await _db.syncMetaDao.getLastSyncedAt(
      SyncTarget.activities.metaKey,
    );
    final guideSync = await _db.syncMetaDao.getLastSyncedAt(
      SyncTarget.audioGuides.metaKey,
    );
    final attractionById = {for (final a in attractions) a.id: a};
    return SearchCorpus(
      sources: [
        for (final a in attractions) _fromAttraction(a),
        for (final a in activities) _fromActivity(a),
        for (final g in guides)
          _fromGuide(g, attractionById[g.matchedAttractionId]),
      ],
      emptyTypes: {
        if (attractionSync == null) SearchResultType.attraction,
        if (activitySync == null) SearchResultType.activity,
        if (guideSync == null) SearchResultType.audioGuide,
      },
    );
  }

  SearchSource _fromAttraction(AttractionTableData r) {
    final district = r.distric.trim();
    final categories = _namesOf(r.categoriesJson);
    return SearchSource(
      type: SearchResultType.attraction,
      id: r.id,
      title: r.name,
      subtitle: [
        if (district.isNotEmpty) district,
        if (categories.isNotEmpty) categories.join('・'),
      ].join(' · '),
      imageUrl: _firstImageUrl(r.imagesJson),
      keywords: [district, ...categories, ..._namesOf(r.friendliesJson)],
      address: r.address,
      body: r.introduction,
    );
  }

  SearchSource _fromActivity(ActivityTableData r) {
    final district = r.distric.trim();
    final dates = _dateRange(r.begin, r.end);
    return SearchSource(
      type: SearchResultType.activity,
      id: r.id,
      title: r.title,
      subtitle: [
        if (district.isNotEmpty) district,
        if (dates.isNotEmpty) dates,
      ].join(' · '),
      keywords: [district, r.organizer],
      address: r.address,
      body: r.description,
    );
  }

  SearchSource _fromGuide(AudioGuideTableData r, AttractionTableData? place) {
    final summary = SearchNormalizer.stripHtml(r.summary ?? '');
    final snippet = summary.runes.length > 40
        ? '${String.fromCharCodes(summary.runes.take(40))}…'
        : summary;
    return SearchSource(
      type: SearchResultType.audioGuide,
      id: r.id,
      title: r.title,
      subtitle: snippet.isNotEmpty ? snippet : (place?.name ?? ''),
      // The matched attraction makes "故宮" find its guide even when the guide
      // title is worded differently.
      keywords: [
        if (place != null) place.name,
        if (place != null) place.distric,
      ],
      body: r.summary ?? '',
    );
  }

  static List<String> _namesOf(String json) => _readList(json, 'name');

  static String? _firstImageUrl(String json) {
    final sources = _readList(json, 'src');
    return sources.isEmpty ? null : sources.first;
  }

  static List<String> _readList(String json, String key) {
    try {
      final decoded = jsonDecode(json);
      if (decoded is! List<dynamic>) return const <String>[];
      return [
        for (final item in decoded)
          if (item is Map<String, dynamic> && item[key] is String)
            (item[key] as String).trim(),
      ];
    } on FormatException {
      return const <String>[];
    }
  }

  static String _dateRange(String begin, String end) {
    final from = _dateOnly(begin);
    final to = _dateOnly(end);
    if (from.isEmpty) return '';
    return to.isEmpty || to == from ? from : '$from ~ $to';
  }

  static String _dateOnly(String value) {
    final text = value.trim();
    return text.length >= 10 ? text.substring(0, 10) : text;
  }
}
