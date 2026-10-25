import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/app/design_system/app_theme.dart';
import 'package:mindflow/features/conversation/data/models/attachment.dart';
import 'package:mindflow/features/conversation/presentation/widgets/thread_composer.dart';
import 'package:mindflow/l10n/l10n.dart';

void main() {
  final pdf = Attachment(
    bytes: Uint8List.fromList([1]),
    mimeType: Attachment.pdfType,
    name: 'notes.pdf',
    language: 'en',
  );

  Future<void> pump(
    WidgetTester tester, {
    Attachment? attachment,
    ValueChanged<Attachment?>? onAttachmentChanged,
  }) {
    return tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          bottomNavigationBar: ThreadComposer(
            controller: TextEditingController(),
            canSend: true,
            onChanged: (_) {},
            onSend: () {},
            attachment: attachment,
            onAttachmentChanged: onAttachmentChanged ?? (_) {},
          ),
        ),
      ),
    );
  }

  testWidgets('offers to attach a photo or PDF', (tester) async {
    await pump(tester);

    expect(find.byTooltip('Attach a photo or PDF'), findsOneWidget);
    expect(find.text('notes.pdf'), findsNothing);
  });

  testWidgets('shows what will be sent, which can be taken off', (
    tester,
  ) async {
    Attachment? changed = pdf;
    await pump(
      tester,
      attachment: pdf,
      onAttachmentChanged: (attachment) => changed = attachment,
    );

    expect(find.text('notes.pdf'), findsOneWidget);
    await tester.tap(find.byTooltip('Remove attachment'));
    expect(changed, isNull);
  });
}
