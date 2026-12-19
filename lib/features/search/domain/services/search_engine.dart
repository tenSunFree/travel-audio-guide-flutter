import 'package:flutter_travel_audio_guide/features/search/domain/entities/search_entities.dart';
import 'package:flutter_travel_audio_guide/features/search/domain/services/search_normalizer.dart';

// Match tiers, higher is better.
const int _tierTitleExact = 5;
const int _tierTitle = 4;
const int _tierKeyword = 3;
const int _tierAddress = 2;
const int _tierBody = 1;

/// In-memory search index over the locally synced data.
///
/// Rules (identical on every platform):
/// - The query is normalized, split on spaces, and EVERY token must match.
/// - A document's tier is its weakest token's tier
///   (title exact > title > keywords > address > body).
/// - Same tier: attraction, then activity, then audio guide, then shorter
///   title, then title order.
class SearchEngine {
  SearchEngine._(this._docs, this.emptyTypes);

  /// Builds the index. Normalizing every body is the expensive part, so keep
  /// the instance and rebuild only when the corpus changes.
  factory SearchEngine.fromCorpus(SearchCorpus corpus) {
    return SearchEngine._(
      [for (final source in corpus.sources) _SearchDoc.from(source)],
      corpus.emptyTypes,
    );
  }

  static const int _maxBodyLength = 3000;

  final List<_SearchDoc> _docs;
  final Set<SearchResultType> emptyTypes;

  int get documentCount => _docs.length;

  SearchOutcome search(String rawQuery) {
    final query = SearchNormalizer.normalize(rawQuery);
    if (query.isEmpty) {
      return SearchOutcome(
        query: query,
        results: const <SearchResult>[],
        emptyTypes: emptyTypes,
      );
    }
    final tokens = query.split(' ');
    final compact = tokens.join();
    final hits = <_Hit>[];
    for (final doc in _docs) {
      final tier = doc.tierFor(tokens, compact);
      if (tier > 0) hits.add(_Hit(doc, tier));
    }
    hits.sort(_compareHits);
    return SearchOutcome(
      query: query,
      results: [for (final hit in hits) hit.doc.result],
      emptyTypes: emptyTypes,
    );
  }

  static int _compareHits(_Hit a, _Hit b) {
    final byTier = b.tier.compareTo(a.tier);
    if (byTier != 0) return byTier;
    final byType = a.doc.result.type.index.compareTo(b.doc.result.type.index);
    if (byType != 0) return byType;
    final byLength = a.doc.title.length.compareTo(b.doc.title.length);
    if (byLength != 0) return byLength;
    final byTitle = a.doc.title.compareTo(b.doc.title);
    return byTitle != 0 ? byTitle : a.doc.result.id.compareTo(b.doc.result.id);
  }
}

class _Hit {
  const _Hit(this.doc, this.tier);

  final _SearchDoc doc;
  final int tier;
}

class _SearchDoc {
  _SearchDoc({
    required this.result,
    required this.title,
    required this.titleCompact,
    required this.keywords,
    required this.address,
    required this.body,
  });

  factory _SearchDoc.from(SearchSource source) {
    final title = SearchNormalizer.normalize(source.title);
    var body = SearchNormalizer.normalize(
      SearchNormalizer.stripHtml(source.body),
    );
    if (body.runes.length > SearchEngine._maxBodyLength) {
      body = String.fromCharCodes(body.runes.take(SearchEngine._maxBodyLength));
    }
    return _SearchDoc(
      result: SearchResult(
        type: source.type,
        id: source.id,
        title: source.title,
        subtitle: source.subtitle,
        imageUrl: source.imageUrl,
      ),
      title: title,
      titleCompact: title.replaceAll(' ', ''),
      keywords: SearchNormalizer.normalize(source.keywords.join(' ')),
      address: SearchNormalizer.normalize(source.address),
      body: body,
    );
  }

  final SearchResult result;
  final String title;
  final String titleCompact;
  final String keywords;
  final String address;
  final String body;

  int tierFor(List<String> tokens, String compact) {
    if (titleCompact == compact) return _tierTitleExact;
    if (titleCompact.contains(compact)) return _tierTitle;
    var weakest = _tierTitle;
    for (final token in tokens) {
      final tier = _tokenTier(token);
      if (tier == 0) return 0;
      if (tier < weakest) weakest = tier;
    }
    return weakest;
  }

  int _tokenTier(String token) {
    if (title == token || titleCompact == token) return _tierTitleExact;
    if (title.contains(token) || titleCompact.contains(token)) {
      return _tierTitle;
    }
    if (keywords.contains(token)) return _tierKeyword;
    if (address.contains(token)) return _tierAddress;
    if (body.contains(token)) return _tierBody;
    return 0;
  }
}
