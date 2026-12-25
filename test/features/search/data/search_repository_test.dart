import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_travel_audio_guide/core/database/app_database.dart';
import 'package:flutter_travel_audio_guide/core/sync/app_sync_service.dart';
import 'package:flutter_travel_audio_guide/features/attraction/data/models/attraction_model.dart';
import 'package:flutter_travel_audio_guide/features/search/data/repositories/search_repository_impl.dart';
import 'package:flutter_travel_audio_guide/features/search/domain/entities/search_entities.dart';
import 'package:flutter_travel_audio_guide/features/search/domain/services/search_engine.dart';

void main() {
  test(
    'empty successful sync is distinct from never synced; changes emit',
    () async {
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);
      final repository = SearchRepositoryImpl(db);
      final initial = await repository.watchCorpus().first;
      expect(initial.emptyTypes, SearchResultType.values.toSet());
      await db.syncMetaDao.saveLastSyncedAt(SyncTarget.activities.metaKey);
      final ready = await repository.watchCorpus().first;
      expect(ready.emptyTypes, isNot(contains(SearchResultType.activity)));

      final changed = repository.watchCorpus().firstWhere(
        (corpus) => corpus.sources.isNotEmpty,
      );
      await db.attractionDao.upsertAll([
        const AttractionModel(id: 1, name: '故宮', distric: '士林區'),
      ]);
      final outcome = SearchEngine.fromCorpus(await changed).search('故宮 士林');
      expect(outcome.results.single.id, 1);
    },
  );
}
