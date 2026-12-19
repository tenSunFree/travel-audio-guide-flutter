import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_travel_audio_guide/features/search/domain/services/search_normalizer.dart';

void main() {
  test('HTML hidden elements and quoted attributes are not indexed', () {
    expect(
      SearchNormalizer.stripHtml(
        '<p>故宮</p><script>secret</script><a title="a > b">展覽</a>',
      ),
      '故宮 展覽',
    );
  });

  group('SearchNormalizer.normalize', () {
    test('folds 臺 into 台', () {
      expect(SearchNormalizer.normalize('臺北'), '台北');
    });

    test('folds full-width digits', () {
      expect(SearchNormalizer.normalize('台北１０１'), '台北101');
    });

    test('folds full-width letters and lower-cases', () {
      expect(SearchNormalizer.normalize('ＴＡＩＰＥＩ'), 'taipei');
      expect(SearchNormalizer.normalize('Taipei'), 'taipei');
    });

    test('trims and collapses whitespace, including full-width space', () {
      expect(SearchNormalizer.normalize('  Taipei   101  '), 'taipei 101');
      expect(SearchNormalizer.normalize('台北　101'), '台北 101');
    });

    test('empty and blank input', () {
      expect(SearchNormalizer.normalize(''), '');
      expect(SearchNormalizer.normalize('   '), '');
    });
  });

  group('SearchNormalizer.stripHtml', () {
    test('removes block tags and decodes nbsp', () {
      expect(SearchNormalizer.stripHtml('<p>故宮&nbsp;博物院</p>'), '故宮 博物院');
    });

    test('keeps link text but not attributes', () {
      final text = SearchNormalizer.stripHtml(
        '<a href="https://example.com">連結</a>',
      );
      expect(text, '連結');
      expect(text.contains('href'), isFalse);
    });

    test('decodes numeric entities', () {
      expect(SearchNormalizer.stripHtml('&#20013;&#x6587;'), '中文');
    });

    test('does not split a word wrapped in inline tags', () {
      expect(SearchNormalizer.stripHtml('故<b>宮</b>'), '故宮');
    });
  });
}
