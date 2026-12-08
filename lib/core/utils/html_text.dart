/// Converts the small HTML fragments PrestaShop stores in product descriptions into plain text.
String htmlToPlainText(String html) {
  if (html.isEmpty) return '';

  final String text = html
      .replaceAll(RegExp(r'</p>|<br\s*/?>|</li>|</h[1-6]>', caseSensitive: false), '\n')
      .replaceAll(RegExp(r'<li[^>]*>', caseSensitive: false), '• ')
      .replaceAll(RegExp(r'<[^>]+>'), '')
      .replaceAll('&nbsp;', ' ')
      .replaceAll('&amp;', '&')
      .replaceAll('&quot;', '"')
      .replaceAll('&#39;', "'")
      .replaceAll('&lt;', '<')
      .replaceAll('&gt;', '>');

  return text
      .split('\n')
      .map((line) => line.trim())
      .where((line) => line.isNotEmpty)
      .join('\n\n');
}
