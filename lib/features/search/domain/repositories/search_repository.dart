import 'package:flutter_travel_audio_guide/features/search/domain/entities/search_entities.dart';

abstract class SearchRepository {
  /// Emits the searchable corpus once, then again every time the local
  /// attraction / activity / audio guide tables change (e.g. after a sync).
  Stream<SearchCorpus> watchCorpus();
}
