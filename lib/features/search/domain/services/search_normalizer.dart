import 'package:html/dom.dart' as dom;
import 'package:html/parser.dart' as html;

/// Limited Traditional Chinese folding, not full Unicode NFKC.
class SearchNormalizer {
  const SearchNormalizer._();

  static const _variants = {'臺': '台', '裏': '裡', '峯': '峰', '羣': '群', '綫': '線'};
  static final _whitespace = RegExp(r'[\s\u00a0\u3000]+');
  static const _blocks = {
    'p',
    'br',
    'div',
    'li',
    'ul',
    'ol',
    'h1',
    'h2',
    'h3',
    'h4',
    'h5',
    'h6',
    'tr',
    'td',
    'table',
    'section',
    'article',
    'hr',
  };
  static const _hidden = {'script', 'style', 'template', 'noscript'};

  static String normalize(String input) {
    final buffer = StringBuffer();
    for (final rune in input.runes) {
      var code = rune;
      if (code == 0x3000) {
        code = 0x20;
      } else if (code >= 0xFF01 && code <= 0xFF5E) {
        code -= 0xFEE0;
      }
      final char = String.fromCharCode(code);
      buffer.write(_variants[char] ?? char);
    }
    return buffer.toString().toLowerCase().replaceAll(_whitespace, ' ').trim();
  }

  /// Extract visible text, decode entities once, preserve inline words.
  static String stripHtml(String input) {
    final buffer = StringBuffer();
    void visit(dom.Node node) {
      if (node is dom.Text) {
        buffer.write(node.data);
        return;
      }
      final tag = node is dom.Element ? node.localName : null;
      if (_hidden.contains(tag)) return;
      if (_blocks.contains(tag)) buffer.write(' ');
      node.nodes.forEach(visit);
      if (_blocks.contains(tag)) buffer.write(' ');
    }

    visit(html.parseFragment(input));
    return buffer.toString().replaceAll(_whitespace, ' ').trim();
  }
}
