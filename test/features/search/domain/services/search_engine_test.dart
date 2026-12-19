import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_travel_audio_guide/features/search/domain/entities/search_entities.dart';
import 'package:flutter_travel_audio_guide/features/search/domain/services/search_engine.dart';

SearchEngine _engine({Set<SearchResultType> empty = const {}}) {
  return SearchEngine.fromCorpus(
    SearchCorpus(
      emptyTypes: empty,
      sources: const [
        SearchSource(
          type: SearchResultType.attraction,
          id: 1,
          title: '國立故宮博物院',
          keywords: ['士林區', '博物館'],
          address: '臺北市士林區至善路二段221號',
          body: '<p>收藏中國歷代<b>文物</b></p>',
        ),
        SearchSource(
          type: SearchResultType.attraction,
          id: 2,
          title: '國立臺灣博物館',
          keywords: ['中正區', '博物館'],
        ),
        SearchSource(
          type: SearchResultType.attraction,
          id: 3,
          title: '台北101',
          keywords: ['信義區', '親子共遊'],
        ),
        SearchSource(
          type: SearchResultType.activity,
          id: 10,
          title: '博物館之夜',
          keywords: ['中正區'],
        ),
        SearchSource(
          type: SearchResultType.audioGuide,
          id: 20,
          title: '故宮博物院語音導覽',
          body: '歷史與文化故事 <a href="https://x.test">more</a>',
        ),
        SearchSource(
          type: SearchResultType.attraction,
          id: 4,
          title: 'Taipei Zoo',
        ),
        SearchSource(
          type: SearchResultType.attraction,
          id: 5,
          title: '台北 當代藝術館',
        ),
      ],
    ),
  );
}

List<int> _ids(SearchOutcome outcome) => [
  for (final r in outcome.results) r.id,
];

void main() {
  test('exact multi-token title outranks a partial title', () {
    final engine = SearchEngine.fromCorpus(
      const SearchCorpus(
        emptyTypes: {},
        sources: [
          SearchSource(
            type: SearchResultType.attraction,
            id: 1,
            title: '台北101觀景台',
          ),
          SearchSource(type: SearchResultType.activity, id: 2, title: '台北 101'),
        ],
      ),
    );
    expect(_ids(engine.search('台北 101')), [2, 1]);
  });

  test('same type/title has stable ID tie-breaker', () {
    final engine = SearchEngine.fromCorpus(
      const SearchCorpus(
        emptyTypes: {},
        sources: [
          SearchSource(type: SearchResultType.attraction, id: 9, title: '故宮'),
          SearchSource(type: SearchResultType.attraction, id: 2, title: '故宮'),
        ],
      ),
    );
    expect(_ids(engine.search('故宮')), [2, 9]);
  });

  test('台北 / 臺北 and full-width digits all match 台北101', () {
    final engine = _engine();
    expect(_ids(engine.search('台北101')), contains(3));
    expect(_ids(engine.search('臺北101')), contains(3));
    expect(_ids(engine.search('台北１０１')), contains(3));
  });

  test('English is case- and width-insensitive', () {
    final engine = _engine();
    expect(_ids(engine.search('TAIPEI')), [4]);
    expect(_ids(engine.search('ＴＡＩＰＥＩ')), [4]);
  });

  test('surrounding and repeated spaces are ignored', () {
    final engine = _engine();
    expect(_ids(engine.search('  故宮  ')), _ids(engine.search('故宮')));
  });

  test('"台北 101" still finds a title written "台北101"', () {
    expect(_ids(_engine().search('台北 101')), contains(3));
  });

  test('"台北當代" (no space) finds a title written with a space', () {
    expect(_ids(_engine().search('台北當代')), contains(5));
  });

  test('attraction ranks before the audio guide of the same name', () {
    expect(_ids(_engine().search('故宮')), [1, 20]);
  });

  test('exact title match outranks partial match', () {
    final engine = SearchEngine.fromCorpus(
      const SearchCorpus(
        emptyTypes: {},
        sources: [
          SearchSource(
            type: SearchResultType.attraction,
            id: 1,
            title: '台北101觀景台',
          ),
          SearchSource(type: SearchResultType.activity, id: 2, title: '台北101'),
        ],
      ),
    );
    expect(_ids(engine.search('台北101')), [2, 1]);
  });

  test('title matches outrank keyword-only matches', () {
    // 2 (title, attraction) and 10 (title, activity) tie on tier and are
    // ordered by type; 1 only has 博物館 as a keyword, so it comes last.
    expect(_ids(_engine().search('博物館')), [2, 10, 1]);
  });

  test('searches body text, with HTML removed', () {
    final engine = _engine();
    expect(_ids(engine.search('文物')), [1]);
    // Markup must never be searchable.
    expect(_ids(engine.search('href')), isEmpty);
    expect(_ids(engine.search('https')), isEmpty);
  });

  test('every token must match (AND)', () {
    final engine = _engine();
    expect(_ids(engine.search('故宮 士林')), [1]);
    expect(_ids(engine.search('故宮 信義')), isEmpty);
  });

  test('searches the address', () {
    expect(_ids(_engine().search('至善路')), [1]);
  });

  test('blank query returns nothing', () {
    expect(_engine().search('   ').results, isEmpty);
  });

  test('unknown keyword returns nothing', () {
    expect(_engine().search('不存在的關鍵字xyz').results, isEmpty);
  });

  test('type filter and counts', () {
    final outcome = _engine().search('故宮');
    expect(outcome.countOf(null), 2);
    expect(outcome.countOf(SearchResultType.attraction), 1);
    expect(outcome.countOf(SearchResultType.audioGuide), 1);
    expect(outcome.countOf(SearchResultType.activity), 0);
  });

  test('reports types that have no local data', () {
    final engine = _engine(empty: {SearchResultType.activity});
    final outcome = engine.search('故宮');
    expect(outcome.isDataMissing, isTrue);
    expect(outcome.hasNoData, isFalse);
    expect(outcome.emptyTypes, {SearchResultType.activity});
  });

  test('5,000 documents return expected matches', () {
    final engine = SearchEngine.fromCorpus(
      SearchCorpus(
        emptyTypes: const {},
        sources: [
          for (var i = 0; i < 5000; i++)
            SearchSource(
              type: SearchResultType.attraction,
              id: i,
              title: '景點$i',
              keywords: const ['中正區'],
              address: '台北市中正區某路$i號',
              body: '這是第$i個景點的介紹。' * 60,
            ),
        ],
      ),
    );
    final outcome = engine.search('景點42');
    expect(outcome.results, isNotEmpty);
    expect(outcome.results.first.id, 42);
  });
}
