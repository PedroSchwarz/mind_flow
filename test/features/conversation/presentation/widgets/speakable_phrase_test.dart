import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/app/design_system/app_theme.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/app/speech/speech_player.dart';
import 'package:mindflow/app/speech/voice_recorder.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:mindflow/features/conversation/presentation/explain/widgets/explainable_markdown.dart';
import 'package:mindflow/features/conversation/presentation/widgets/speakable_phrase.dart';
import 'package:mindflow/features/speaking/data/repositories/pronunciation_repository.dart';
import 'package:mindflow/features/speaking/presentation/bloc/phrase_practice_cubit.dart';
import 'package:mindflow/features/speaking/presentation/widgets/phrase_practice_sheet.dart';
import 'package:mindflow/l10n/l10n.dart';
import 'package:mocktail/mocktail.dart';

class _MockSpeechPlayer extends Mock implements SpeechPlayer {}

class _MockVoiceRecorder extends Mock implements VoiceRecorder {}

class _MockPronunciationRepository extends Mock
    implements PronunciationRepository {}

void main() {
  const answer = 'Say [Guten Morgen](speak:) in the morning.';

  late _MockSpeechPlayer player;
  PhrasePracticeRequest? opened;

  setUp(() {
    player = _MockSpeechPlayer();
    when(
      () => player.speak(any(), language: any(named: 'language')),
    ).thenAnswer((_) async => true);
    when(player.stop).thenAnswer((_) async {});
    final recorder = _MockVoiceRecorder();
    when(recorder.dispose).thenAnswer((_) async {});
    opened = null;
    locator
        .registerFactoryParam<PhrasePracticeCubit, PhrasePracticeRequest, void>(
          (request, _) {
            opened = request;
            return PhrasePracticeCubit(
              request: request,
              speechPlayer: player,
              recorder: recorder,
              pronunciationRepository: _MockPronunciationRepository(),
            );
          },
        );
  });

  tearDown(locator.reset);

  Future<void> pump(WidgetTester tester, {PracticeLanguage? language}) {
    return tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        locale: const Locale('pt'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: ExplainableMarkdown(data: answer, practiceLanguage: language),
        ),
      ),
    );
  }

  testWidgets('tapping a marked phrase opens practice and reads it', (
    tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await pump(tester, language: PracticeLanguage.german);

    expect(find.textContaining('speak:'), findsNothing);
    await tester.tap(find.bySemanticsLabel('Praticar: Guten Morgen'));
    await tester.pumpAndSettle();

    expect(find.byType(PhrasePracticeSheet), findsOneWidget);
    expect(opened?.phrase, 'Guten Morgen');
    expect(opened?.language, PracticeLanguage.german);
    // Tips in the app's language.
    expect(opened?.explainIn, 'pt');
    verify(() => player.speak('Guten Morgen', language: 'de-DE')).called(1);
    semantics.dispose();
  });

  testWidgets('without a voice, the sheet says how to add one', (tester) async {
    when(
      () => player.speak(any(), language: any(named: 'language')),
    ).thenAnswer((_) async => false);
    await pump(tester, language: PracticeLanguage.german);

    await tester.tap(find.byType(SpeakablePhrase));
    await tester.pumpAndSettle();

    expect(find.textContaining('voz em Deutsch'), findsOneWidget);
  });

  testWidgets('without a language, the phrase is plain text', (tester) async {
    await pump(tester);

    expect(find.byType(SpeakablePhrase), findsNothing);
    expect(find.textContaining('Guten Morgen'), findsOneWidget);
    expect(find.textContaining('speak:'), findsNothing);
  });
}
