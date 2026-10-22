import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/app/design_system/app_theme.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/app/speech/speech_player.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:mindflow/features/conversation/presentation/explain/widgets/explainable_markdown.dart';
import 'package:mindflow/features/conversation/presentation/widgets/speakable_phrase.dart';
import 'package:mindflow/l10n/l10n.dart';
import 'package:mocktail/mocktail.dart';

class _MockSpeechPlayer extends Mock implements SpeechPlayer {}

void main() {
  const answer = 'Say [Guten Morgen](speak:) in the morning.';

  late _MockSpeechPlayer player;

  setUp(() {
    player = _MockSpeechPlayer();
    when(
      () => player.speak(any(), language: any(named: 'language')),
    ).thenAnswer((_) async => true);
    locator.registerSingleton<SpeechPlayer>(player);
  });

  tearDown(locator.reset);

  Future<void> pump(WidgetTester tester, {PracticeLanguage? language}) {
    return tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: ExplainableMarkdown(data: answer, practiceLanguage: language),
        ),
      ),
    );
  }

  testWidgets('tapping a marked phrase reads it in its language', (
    tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await pump(tester, language: PracticeLanguage.german);

    expect(find.textContaining('speak:'), findsNothing);
    await tester.tap(find.bySemanticsLabel('Listen: Guten Morgen'));
    await tester.pump();

    verify(() => player.speak('Guten Morgen', language: 'de-DE')).called(1);
    semantics.dispose();
  });

  testWidgets('without a voice, it says how to add one', (tester) async {
    when(
      () => player.speak(any(), language: any(named: 'language')),
    ).thenAnswer((_) async => false);
    await pump(tester, language: PracticeLanguage.german);

    await tester.tap(find.byType(SpeakablePhrase));
    await tester.pump();

    expect(find.textContaining('no Deutsch voice'), findsOneWidget);
  });

  testWidgets('without a language, the phrase is plain text', (tester) async {
    await pump(tester);

    expect(find.byType(SpeakablePhrase), findsNothing);
    expect(find.textContaining('Guten Morgen'), findsOneWidget);
    expect(find.textContaining('speak:'), findsNothing);
  });
}
