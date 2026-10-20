import 'dart:async';
import 'dart:developer';
import 'dart:typed_data';
import 'dart:ui';

import 'package:mindflow/features/conversation/data/models/conversation_message.dart';
import 'package:mindflow/features/conversation/data/models/conversation_thread.dart';
import 'package:mindflow/features/conversation/data/models/lesson_diagram.dart';
import 'package:mindflow/features/conversation/export/lesson_pdf.dart';
import 'package:mindflow/features/conversation/export/widget_capture.dart';
import 'package:mindflow/features/conversation/presentation/widgets/lesson_diagram_view.dart';
import 'package:mindflow/features/topics/data/models/topic_catalog.dart';
import 'package:mindflow/l10n/l10n.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

/// Builds a conversation's PDF and hands it to the system share sheet.
class LessonExporter {
  LessonExporter({
    Future<LessonPdfFonts?> Function()? loadFonts,
    Future<bool> Function(Uint8List bytes, String filename)? share,
    TopicCatalog Function()? topics,
  }) : _loadFonts = loadFonts ?? _googleFonts,
       _share = share ?? _systemShare,
       _topics = topics ?? (() => const TopicCatalog());

  /// Diagrams are drawn this wide, then scaled to the page: about the
  /// width of a phone, where their layout was designed.
  static const double diagramWidth = 420;

  final Future<LessonPdfFonts?> Function() _loadFonts;
  final Future<bool> Function(Uint8List bytes, String filename) _share;

  /// The current topics, to name the learner's own.
  final TopicCatalog Function() _topics;

  /// Builds the PDF in [locale]'s language and shares it. Whether the share
  /// sheet completed.
  Future<bool> share(
    ConversationThread thread, {
    required Locale locale,
  }) async {
    final AppLocalizations l10n = lookupAppLocalizations(locale);
    final (LessonPdfFonts? fonts, Map<String, Uint8List> diagrams) = await (
      _loadFonts(),
      _drawDiagrams(thread, locale),
    ).wait;
    final Uint8List bytes = await buildLessonPdf(
      thread,
      l10n: l10n,
      fonts: fonts,
      diagrams: diagrams,
      topics: _topics(),
    );
    return _share(bytes, fileName(thread.conversation.question));
  }

  /// A file name from [title]: lowercase words joined by dashes.
  static String fileName(String title) {
    final String slug = title
        .toLowerCase()
        .replaceAll(RegExp(r'[^\p{L}\p{N}]+', unicode: true), '-')
        .replaceAll(RegExp(r'^-+|-+$'), '');
    final String short = slug.length > 60
        ? slug.substring(0, 60).replaceAll(RegExp(r'-+$'), '')
        : slug;
    return 'mindflow-${short.isEmpty ? 'lesson' : short}.pdf';
  }

  static Future<Map<String, Uint8List>> _drawDiagrams(
    ConversationThread thread,
    Locale locale,
  ) async {
    final Map<String, Uint8List> diagrams = {};
    for (final ConversationMessage message in thread.messages) {
      final LessonDiagram? diagram = message.insights?.diagram;
      if (diagram == null) continue;
      diagrams[message.id] = await captureWidget(
        LessonDiagramView(diagram: diagram),
        width: diagramWidth,
        locale: locale,
      );
    }
    return diagrams;
  }

  /// Noto Sans, downloaded once and then cached by `printing`. Offline the
  /// first time, the document falls back to the standard PDF fonts.
  static Future<LessonPdfFonts?> _googleFonts() async {
    try {
      final (
        pw.Font regular,
        pw.Font bold,
        pw.Font italic,
        pw.Font boldItalic,
      ) = await (
        PdfGoogleFonts.notoSansRegular(),
        PdfGoogleFonts.notoSansBold(),
        PdfGoogleFonts.notoSansItalic(),
        PdfGoogleFonts.notoSansBoldItalic(),
      ).wait.timeout(const Duration(seconds: 10));
      return (
        regular: regular,
        bold: bold,
        italic: italic,
        boldItalic: boldItalic,
      );
    } on Object catch (e, st) {
      log(
        'PDF fonts unavailable, using the standard ones',
        error: e,
        stackTrace: st,
        name: 'LessonExporter',
      );
      return null;
    }
  }

  static Future<bool> _systemShare(Uint8List bytes, String filename) {
    return Printing.sharePdf(bytes: bytes, filename: filename);
  }
}
