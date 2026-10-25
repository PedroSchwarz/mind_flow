import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/app/design_system/app_theme.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:mindflow/features/learn/presentation/widgets/language_path_card.dart';
import 'package:mindflow/features/paths/presentation/widgets/practice_language_picker.dart';
import 'package:mindflow/l10n/l10n.dart';

void main() {
  Future<void> pump(WidgetTester tester, Widget child) {
    return tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: child),
      ),
    );
  }

  testWidgets('the card offers speaking practice', (tester) async {
    var taps = 0;
    await pump(tester, LanguagePathCard(onTap: () => taps++));

    expect(find.text('Practice a language'), findsOneWidget);
    await tester.tap(find.byType(LanguagePathCard));
    expect(taps, 1);
  });

  group('the language picker', () {
    /// Opens the picker with [open] and returns what it picks.
    Future<PracticeLanguageChoice?> pick(
      WidgetTester tester,
      Future<PracticeLanguageChoice?> Function(BuildContext) open,
      String option, {
      void Function()? whileOpen,
    }) async {
      Future<PracticeLanguageChoice?>? result;
      await pump(
        tester,
        Builder(
          builder: (context) => TextButton(
            onPressed: () => result = open(context),
            child: const Text('Open'),
          ),
        ),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      whileOpen?.call();
      await tester.tap(find.text(option));
      await tester.pumpAndSettle();
      return result;
    }

    testWidgets('can turn speaking practice off on a path', (tester) async {
      final PracticeLanguageChoice? choice = await pick(
        tester,
        (context) => showPracticeLanguagePicker(
          context,
          selected: PracticeLanguage.german,
        ),
        'Off',
      );

      expect(choice, (language: null));
    });

    testWidgets('from Learn, only offers languages', (tester) async {
      final PracticeLanguageChoice? choice = await pick(
        tester,
        (context) => showPracticeLanguagePicker(
          context,
          selected: null,
          canTurnOff: false,
          title: 'Practice a language',
        ),
        'Español',
        whileOpen: () {
          expect(find.text('Practice a language'), findsOneWidget);
          expect(find.text('Off'), findsNothing);
        },
      );

      expect(choice, (language: PracticeLanguage.spanish));
    });
  });
}
