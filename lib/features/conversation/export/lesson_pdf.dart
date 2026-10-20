import 'dart:typed_data';

import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:mindflow/features/conversation/data/models/answer_insights.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/data/models/conversation_message.dart';
import 'package:mindflow/features/conversation/data/models/conversation_thread.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/conversation/domain/enums/message_role.dart';
import 'package:mindflow/features/conversation/export/markdown_pdf.dart';
import 'package:mindflow/features/conversation/presentation/extensions/learning_level_label.dart';
import 'package:mindflow/features/topics/data/models/topic_catalog.dart';
import 'package:mindflow/features/topics/presentation/extensions/user_interest_display.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:mindflow/l10n/l10n.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

/// The fonts of the document. Without them it falls back to the PDF
/// standard fonts, which lack some characters (curly quotes, many scripts).
typedef LessonPdfFonts = ({
  pw.Font regular,
  pw.Font bold,
  pw.Font italic,
  pw.Font boldItalic,
});

/// A conversation or lesson as a PDF: its title and details, then every
/// exchange with the answer's diagram and takeaways.
Future<Uint8List> buildLessonPdf(
  ConversationThread thread, {
  required AppLocalizations l10n,
  LessonPdfFonts? fonts,

  /// Names the learner's own topics.
  TopicCatalog topics = const TopicCatalog(),

  /// Each answer's diagram as a PNG, by message id.
  Map<String, Uint8List> diagrams = const {},
  DateTime? exportedAt,
}) async {
  const brand = PdfColor.fromInt(0xFF5B3E96);
  const muted = PdfColor.fromInt(0xFF6B6578);
  const panel = PdfColor.fromInt(0xFFF3F0F8);

  final theme = fonts == null
      ? pw.ThemeData.base()
      : pw.ThemeData.withFont(
          base: fonts.regular,
          bold: fonts.bold,
          italic: fonts.italic,
          boldItalic: fonts.boldItalic,
        );
  final pw.TextStyle body = theme.defaultTextStyle.copyWith(
    fontSize: 11,
    lineSpacing: 2,
  );
  final style = MarkdownPdfStyle(
    body: body,
    code: pw.TextStyle(font: pw.Font.courier(), fontSize: 9.5),
    accent: brand,
    muted: muted,
    codeBackground: panel,
  );

  final Conversation conversation = thread.conversation;
  final String locale = l10n.localeName;
  // Dates in the PDF's language, whether or not the app loaded it yet.
  await initializeDateFormatting(locale);
  final String exported = DateFormat.yMMMd(
    locale,
  ).format(exportedAt ?? DateTime.now());
  final List<ConversationMessage> messages = thread.messages;

  final document =
      pw.Document(
        title: conversation.question,
        creator: l10n.appTitle,
      )..addPage(
        pw.MultiPage(
          theme: theme,
          pageFormat: PdfPageFormat.a4,
          margin: const pw.EdgeInsets.fromLTRB(48, 48, 48, 40),
          footer: (context) => pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text(
                l10n.exportFooter(exported),
                style: body.copyWith(fontSize: 8, color: muted),
              ),
              pw.Text(
                l10n.exportPage(context.pageNumber, context.pagesCount),
                style: body.copyWith(fontSize: 8, color: muted),
              ),
            ],
          ),
          build: (context) => [
            pw.Text(
              l10n.appTitle.toUpperCase(),
              style: body.copyWith(
                fontSize: 9,
                color: brand,
                fontWeight: pw.FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
            pw.SizedBox(height: 6),
            pw.Text(
              conversation.question,
              style: body.copyWith(
                fontSize: 22,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 6),
            pw.Text(
              [
                switch (conversation.level) {
                  final LearningLevel level => l10n.lessonLevel(
                    level.label(l10n),
                  ),
                  null => l10n.exportConversation,
                },
                switch (conversation.interest) {
                  final UserInterest interest => interest.labelIn(topics, l10n),
                  null => l10n.interestGeneral,
                },
                DateFormat.yMMMd(locale).format(conversation.createdAt),
              ].join(' · '),
              style: body.copyWith(color: muted),
            ),
            pw.Divider(color: brand, thickness: 1, height: 24),
            for (final (int index, ConversationMessage message)
                in messages.indexed)
              ...switch (message.role) {
                // The opening question is the title.
                MessageRole.user when index == 0 => <pw.Widget>[],
                MessageRole.user => _question(message.text, body, brand),
                MessageRole.model => [
                  ...markdownToPdf(message.text, style),
                  if (diagrams[message.id] case final Uint8List png)
                    _diagram(message.insights!, png, body, panel),
                  if (message.insights case final AnswerInsights insights
                      when insights.takeaways.isNotEmpty)
                    _takeaways(insights, l10n, body, brand, panel),
                ],
              },
          ],
        ),
      );
  return document.save();
}

List<pw.Widget> _question(String text, pw.TextStyle body, PdfColor brand) {
  return [
    pw.SizedBox(height: 14),
    pw.Container(
      padding: const pw.EdgeInsets.only(left: 10),
      decoration: pw.BoxDecoration(
        border: pw.Border(left: pw.BorderSide(color: brand, width: 3)),
      ),
      child: pw.Text(
        text,
        style: body.copyWith(fontSize: 13, fontWeight: pw.FontWeight.bold),
      ),
    ),
    pw.SizedBox(height: 10),
  ];
}

pw.Widget _diagram(
  AnswerInsights insights,
  Uint8List png,
  pw.TextStyle body,
  PdfColor panel,
) {
  // On one page: split, the title is left behind without the drawing.
  return pw.Inseparable(
    child: pw.Container(
      margin: const pw.EdgeInsets.symmetric(vertical: 8),
      padding: const pw.EdgeInsets.all(12),
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: panel, width: 1.5),
        borderRadius: const pw.BorderRadius.all(pw.Radius.circular(8)),
      ),
      child: pw.Column(
        children: [
          if (insights.diagram?.title case final String title
              when title.isNotEmpty) ...[
            pw.Text(
              title,
              style: body.copyWith(fontWeight: pw.FontWeight.bold),
            ),
            pw.SizedBox(height: 8),
          ],
          // About the size it has on a phone: big enough to read, small
          // enough to sit next to its text.
          pw.ConstrainedBox(
            constraints: const pw.BoxConstraints(maxWidth: 360, maxHeight: 420),
            child: pw.Image(pw.MemoryImage(png)),
          ),
        ],
      ),
    ),
  );
}

pw.Widget _takeaways(
  AnswerInsights insights,
  AppLocalizations l10n,
  pw.TextStyle body,
  PdfColor brand,
  PdfColor panel,
) {
  return pw.Container(
    margin: const pw.EdgeInsets.only(top: 4, bottom: 8),
    padding: const pw.EdgeInsets.all(12),
    decoration: pw.BoxDecoration(
      color: panel,
      borderRadius: const pw.BorderRadius.all(pw.Radius.circular(8)),
    ),
    child: pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          l10n.insightsTakeaways,
          style: body.copyWith(color: brand, fontWeight: pw.FontWeight.bold),
        ),
        pw.SizedBox(height: 6),
        for (final String takeaway in insights.takeaways)
          pw.Padding(
            padding: const pw.EdgeInsets.only(top: 3),
            child: pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.SizedBox(
                  width: 14,
                  child: pw.Text('•', style: body.copyWith(color: brand)),
                ),
                pw.Expanded(child: pw.Text(takeaway, style: body)),
              ],
            ),
          ),
      ],
    ),
  );
}
