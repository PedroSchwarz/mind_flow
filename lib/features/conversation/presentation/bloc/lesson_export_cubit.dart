import 'dart:ui';

import 'package:bloc/bloc.dart';
import 'package:mindflow/features/conversation/data/models/conversation_thread.dart';
import 'package:mindflow/features/conversation/export/lesson_exporter.dart';

/// What the last export is doing or how it ended. Every export moves
/// through [exporting], so the page reacts to each outcome once.
enum LessonExportStatus { idle, exporting, failed }

/// Shares a conversation as a PDF.
class LessonExportCubit extends Cubit<LessonExportStatus> {
  LessonExportCubit({required LessonExporter exporter})
    : _exporter = exporter,
      super(.idle);

  final LessonExporter _exporter;

  Future<void> export(
    ConversationThread thread, {
    required Locale locale,
  }) async {
    if (state == .exporting) return;
    emit(.exporting);
    try {
      await _exporter.share(thread, locale: locale);
      if (isClosed) return;
      emit(.idle);
    } on Object catch (e, st) {
      addError(e, st);
      if (isClosed) return;
      emit(.failed);
    }
  }
}
