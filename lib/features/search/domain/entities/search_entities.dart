/// Kinds of content that can show up in search results.
///
/// The order is also the tie-break order in the result list
/// (attractions first, then activities, then audio guides).
enum SearchResultType { attraction, activity, audioGuide }

/// A searchable record handed from the data layer to `SearchEngine`.
///
/// Heavy text such as [body] is only used while building the index and is
/// not kept afterwards; the UI only keeps [SearchResult].
class SearchSource {
  const SearchSource({
    required this.type,
    required this.id,
    required this.title,
    this.subtitle = '',
    this.imageUrl,
    this.keywords = const <String>[],
    this.address = '',
    this.body = '',
  });

  final SearchResultType type;
  final int id;
  final String title;

  /// Text shown under the title in the result list.
  final String subtitle;
  final String? imageUrl;

  /// Short facets: district, categories, tags, organizer...
  final List<String> keywords;
  final String address;

  /// Long free text. May contain HTML.
  final String body;
}

/// What the result list displays.
class SearchResult {
  const SearchResult({
    required this.type,
    required this.id,
    required this.title,
    required this.subtitle,
    this.imageUrl,
  });

  final SearchResultType type;
  final int id;
  final String title;
  final String subtitle;
  final String? imageUrl;
}

/// Everything that is searchable right now.
class SearchCorpus {
  const SearchCorpus({required this.sources, required this.emptyTypes});

  final List<SearchSource> sources;

  /// Types without a recorded successful sync. Cached rows may still exist.
  /// Searching while a type is empty must not claim "no results exist".
  final Set<SearchResultType> emptyTypes;
}

/// Result of one query.
class SearchOutcome {
  const SearchOutcome({
    required this.query,
    required this.results,
    required this.emptyTypes,
  });

  /// The normalized query that was actually matched.
  final String query;
  final List<SearchResult> results;
  final Set<SearchResultType> emptyTypes;

  /// At least one content type has no local data yet.
  bool get isDataMissing => emptyTypes.isNotEmpty;

  /// No matches and no type has a recorded successful sync.
  bool get hasNoData =>
      results.isEmpty && emptyTypes.length == SearchResultType.values.length;

  List<SearchResult> resultsOf(SearchResultType? type) => type == null
      ? results
      : results.where((r) => r.type == type).toList(growable: false);

  int countOf(SearchResultType? type) => resultsOf(type).length;
}
