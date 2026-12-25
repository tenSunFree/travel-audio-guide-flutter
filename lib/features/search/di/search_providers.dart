import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_travel_audio_guide/core/database/database_provider.dart';
import 'package:flutter_travel_audio_guide/features/search/data/repositories/search_repository_impl.dart';
import 'package:flutter_travel_audio_guide/features/search/domain/entities/search_entities.dart';
import 'package:flutter_travel_audio_guide/features/search/domain/repositories/search_repository.dart';
import 'package:flutter_travel_audio_guide/features/search/domain/services/search_engine.dart';

final searchRepositoryProvider = Provider<SearchRepository>((ref) {
  return SearchRepositoryImpl(ref.watch(appDatabaseProvider));
});

/// The in-memory index. Rebuilt automatically when local data changes
/// (for example after the background sync finishes).
final StreamProvider<SearchEngine> searchEngineProvider =
    StreamProvider.autoDispose<SearchEngine>((ref) {
      return ref
          .watch(searchRepositoryProvider)
          .watchCorpus()
          .map(SearchEngine.fromCorpus);
    });

/// One provider instance per query string.
///
/// The URL (`/search?q=...`) is the single source of truth for the query, so a
/// slower old query can never overwrite a newer one: each query lives in its
/// own provider and the page only watches the one in the current URL.
final ProviderFamily<AsyncValue<SearchOutcome>, String> searchOutcomeProvider =
    Provider.autoDispose.family<AsyncValue<SearchOutcome>, String>((
      ref,
      query,
    ) {
      return ref
          .watch(searchEngineProvider)
          .whenData((engine) => engine.search(query));
    });
