import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/app/design_system/app_theme.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/app/speech/speech_player.dart';
import 'package:mindflow/app/speech/voice_recorder.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:mindflow/features/speaking/data/models/pronunciation_feedback.dart';
import 'package:mindflow/features/speaking/data/repositories/pronunciation_repository.dart';
import 'package:mindflow/features/speaking/domain/enums/pronunciation_rating.dart';
import 'package:mindflow/features/speaking/presentation/bloc/phrase_practice_cubit.dart';
import 'package:mindflow/features/study/presentation/quiz/widgets/quiz_spoken_answer.dart';
import 'package:mindflow/l10n/l10n.dart';
import 'package:mocktail/mocktail.dart';

class _MockSpeechPlayer extends Mock implements SpeechPlayer {}

class _MockVoiceRecorder extends Mock implements VoiceRecorder {}

class _MockPronunciationRepository extends Mock
    implements PronunciationRepository {}

void main() {
  late _MockSpeechPlayer player;
  late _MockPronunciationRepository repository;

  setUpAll(() {
    registerFallbackValue(PracticeLanguage.german);
    registerFallbackValue(Uint8List(0));
  });

  setUp(() {
    player = _MockSpeechPlayer();
    when(player.stop).thenAnswer((_) async {});
    final recorder = _MockVoiceRecorder();
    when(recorder.requestPermission).thenAnswer((_) async => true);
    when(recorder.start).thenAnswer((_) async {});
    when(recorder.stop).thenAnswer((_) async => Uint8List.fromList([1]));
    when(recorder.dispose).thenAnswer((_) async {});
    repository = _MockPronunciationRepository();
    when(
      () => repository.check(
        phrase: any(named: 'phrase'),
        language: any(named: 'language'),
        recording: any(named: 'recording'),
        explainIn: any(named: 'explainIn'),
      ),
    ).thenAnswer(
      (_) async => const PronunciationFeedback(
        heard: 'Guten Morgan',
        rating: .close,
        tips: ['The end of Morgen is short.'],
      ),
    );
    locator
        .registerFactoryParam<PhrasePracticeCubit, PhrasePracticeRequest, void>(
          (request, _) => PhrasePracticeCubit(
            request: request,
            speechPlayer: player,
            recorder: recorder,
            pronunciationRepository: repository,
          ),
        );
  });

  tearDown(locator.reset);

  Future<void> pump(
    WidgetTester tester, {
    ValueChanged<PronunciationRating>? onRated,
    VoidCallback? onCantSpeak,
  }) {
    return tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: QuizSpokenAnswer(
            phrase: 'Guten Morgen',
            language: PracticeLanguage.german,
            isAnswered: false,
            onRated: onRated ?? (_) {},
            onCantSpeak: onCantSpeak ?? () {},
          ),
        ),
      ),
    );
  }

  testWidgets('saying it rates the answer, without reading it first', (
    tester,
  ) async {
    final ratings = <PronunciationRating>[];
    await pump(tester, onRated: ratings.add);

    await tester.tap(find.text('Say it'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Stop'));
    await tester.pumpAndSettle();

    expect(ratings, [PronunciationRating.close]);
    expect(find.text('Almost there'), findsOneWidget);
    expect(find.textContaining('Guten Morgan'), findsOneWidget);
    verifyNever(() => player.speak(any(), language: any(named: 'language')));
  });

  testWidgets("can't speak hands the question back", (tester) async {
    var gaveUp = false;
    await pump(tester, onCantSpeak: () => gaveUp = true);

    await tester.tap(find.text("Can't speak now"));

    expect(gaveUp, isTrue);
  });
}
