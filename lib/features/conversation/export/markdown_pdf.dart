import 'package:markdown/markdown.dart' as md;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

/// Colors and text styles for Markdown in a PDF.
class MarkdownPdfStyle {
  const MarkdownPdfStyle({
    required this.body,
    required this.code,
    required this.accent,
    required this.muted,
    required this.codeBackground,
  });

  final pw.TextStyle body;

  /// For inline code and code blocks.
  final pw.TextStyle code;
  final PdfColor accent;
  final PdfColor muted;
  final PdfColor codeBackground;

  pw.TextStyle heading(int level) => body.copyWith(
    fontSize: switch (level) {
      1 => 18,
      2 => 15,
      3 => 13,
      _ => 12,
    },
    fontWeight: pw.FontWeight.bold,
  );
}

/// Turns Markdown (as Gemini writes it: GitHub flavored) into PDF widgets:
/// headings, paragraphs with bold/italic/code/links, nested lists, quotes,
/// code blocks, rules and tables. Images are left out.
List<pw.Widget> markdownToPdf(String markdown, MarkdownPdfStyle style) {
  final List<md.Node> nodes = md.Document(
    extensionSet: md.ExtensionSet.gitHubFlavored,
    encodeHtml: false,
  ).parse(markdown);
  return _MarkdownPdf(style).blocks(nodes);
}

class _MarkdownPdf {
  _MarkdownPdf(this.style);

  final MarkdownPdfStyle style;

  static const double _gap = 6;
  static const double _indent = 14;

  List<pw.Widget> blocks(List<md.Node> nodes) {
    final List<pw.Widget> widgets = [];
    // Inline nodes outside a paragraph (a tight list item) make one.
    final List<md.Node> inline = [];
    void flushInline() {
      if (inline.isEmpty) return;
      widgets.add(_paragraph(List.of(inline)));
      inline.clear();
    }

    for (final node in nodes) {
      if (node is md.Element && _isBlock(node.tag)) {
        flushInline();
        widgets.addAll(_block(node));
      } else {
        inline.add(node);
      }
    }
    flushInline();
    return widgets;
  }

  static bool _isBlock(String tag) => const {
    'h1', 'h2', 'h3', 'h4', 'h5', 'h6', 'p', 'ul', 'ol', 'blockquote', //
    'pre', 'hr', 'table',
  }.contains(tag);

  List<pw.Widget> _block(md.Element element) {
    final List<md.Node> children = element.children ?? const [];
    switch (element.tag) {
      case 'h1' || 'h2' || 'h3' || 'h4' || 'h5' || 'h6':
        return [
          pw.Padding(
            padding: const pw.EdgeInsets.only(top: _gap * 1.5, bottom: _gap),
            child: pw.RichText(
              text: pw.TextSpan(
                children: _spans(
                  children,
                  style.heading(int.parse(element.tag.substring(1))),
                ),
              ),
            ),
          ),
        ];
      case 'p':
        return [_paragraph(children)];
      case 'ul' || 'ol':
        return [_list(element)];
      case 'blockquote':
        return [
          pw.Container(
            margin: const pw.EdgeInsets.only(bottom: _gap),
            padding: const pw.EdgeInsets.only(left: 10),
            decoration: pw.BoxDecoration(
              border: pw.Border(
                left: pw.BorderSide(color: style.accent, width: 2),
              ),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: blocks(children),
            ),
          ),
        ];
      case 'pre':
        return [
          pw.Container(
            width: double.infinity,
            margin: const pw.EdgeInsets.only(bottom: _gap),
            padding: const pw.EdgeInsets.all(8),
            decoration: pw.BoxDecoration(
              color: style.codeBackground,
              borderRadius: const pw.BorderRadius.all(pw.Radius.circular(4)),
            ),
            child: pw.Text(element.textContent.trimRight(), style: style.code),
          ),
        ];
      case 'hr':
        return [pw.Divider(color: style.muted, thickness: 0.5)];
      case 'table':
        return [_table(element)];
      default:
        return blocks(children);
    }
  }

  pw.Widget _paragraph(List<md.Node> children) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: _gap),
      child: pw.RichText(
        text: pw.TextSpan(children: _spans(children, style.body)),
      ),
    );
  }

  pw.Widget _list(md.Element list) {
    final ordered = list.tag == 'ol';
    final int start = int.tryParse(list.attributes['start'] ?? '') ?? 1;
    final List<md.Element> items = [
      for (final md.Node node in list.children ?? const <md.Node>[])
        if (node is md.Element && node.tag == 'li') node,
    ];

    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: _gap / 2),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          for (final (int index, md.Element item) in items.indexed)
            pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.SizedBox(
                  width: _indent + (ordered ? 6 : 0),
                  child: pw.Text(
                    ordered ? '${start + index}.' : '•',
                    style: style.body,
                  ),
                ),
                pw.Expanded(
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: blocks(item.children ?? const []),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  pw.Widget _table(md.Element table) {
    final List<md.Element> rows = [
      for (final md.Node section in table.children ?? const <md.Node>[])
        if (section is md.Element)
          for (final md.Node row in section.children ?? const <md.Node>[])
            if (row is md.Element && row.tag == 'tr') row,
    ];
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: _gap),
      child: pw.Table(
        border: pw.TableBorder.all(color: style.muted, width: 0.5),
        children: [
          for (final md.Element row in rows)
            pw.TableRow(
              children: [
                for (final md.Node cell in row.children ?? const <md.Node>[])
                  if (cell is md.Element)
                    pw.Padding(
                      padding: const pw.EdgeInsets.all(4),
                      child: pw.RichText(
                        text: pw.TextSpan(
                          children: _spans(
                            cell.children ?? const [],
                            cell.tag == 'th'
                                ? style.body.copyWith(
                                    fontWeight: pw.FontWeight.bold,
                                  )
                                : style.body,
                          ),
                        ),
                      ),
                    ),
              ],
            ),
        ],
      ),
    );
  }

  /// Inline nodes as spans, each style building on [base].
  List<pw.InlineSpan> _spans(List<md.Node> nodes, pw.TextStyle base) {
    return [
      for (final md.Node node in nodes)
        switch (node) {
          md.Text(:final String text) => pw.TextSpan(text: text, style: base),
          md.Element(tag: 'strong' || 'b') => pw.TextSpan(
            children: _spans(
              node.children ?? const [],
              base.copyWith(fontWeight: pw.FontWeight.bold),
            ),
          ),
          md.Element(tag: 'em' || 'i') => pw.TextSpan(
            children: _spans(
              node.children ?? const [],
              base.copyWith(fontStyle: pw.FontStyle.italic),
            ),
          ),
          md.Element(tag: 'del') => pw.TextSpan(
            children: _spans(
              node.children ?? const [],
              base.copyWith(decoration: pw.TextDecoration.lineThrough),
            ),
          ),
          md.Element(tag: 'code') => pw.TextSpan(
            text: node.textContent,
            style: style.code.copyWith(
              fontSize: base.fontSize,
              background: pw.BoxDecoration(color: style.codeBackground),
            ),
          ),
          // A phrase to hear and say: emphasized, since paper can't speak.
          md.Element(tag: 'a', :final attributes)
              when attributes['href']?.startsWith('speak:') ?? false =>
            pw.TextSpan(
              children: _spans(
                node.children ?? const [],
                base.copyWith(fontWeight: pw.FontWeight.bold),
              ),
            ),
          md.Element(tag: 'a') => pw.TextSpan(
            children: _spans(
              node.children ?? const [],
              base.copyWith(
                color: style.accent,
                decoration: pw.TextDecoration.underline,
              ),
            ),
          ),
          md.Element(tag: 'br') => pw.TextSpan(text: '\n', style: base),
          md.Element(tag: 'img') => const pw.TextSpan(text: ''),
          md.Element() => pw.TextSpan(
            children: _spans(node.children ?? const [], base),
          ),
          _ => pw.TextSpan(text: node.textContent, style: base),
        },
    ];
  }
}
