import 'dart:async';
import 'dart:typed_data';

import 'package:bloc_test/bloc_test.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/app/speech/speech_player.dart';
import 'package:mindflow/app/speech/voice_recorder.dart';
import 'package:mindflow/features/conversation/data/exceptions/question_exception.dart';
import 'package:mindflow/features/conversation/domain/enums/practice_language.dart';
import 'package:mindflow/features/speaking/data/models/pronunciation_feedback.dart';
import 'package:mindflow/features/speaking/data/repositories/pronunciation_repository.dart';
import 'package:mindflow/features/speaking/presentation/bloc/phrase_practice_cubit.dart';
import 'package:mocktail/mocktail.dart';

class _MockSpeechPlayer extends Mock implements SpeechPlayer {}

class _MockVoiceRecorder extends Mock implements VoiceRecorder {}

class _MockPronunciationRepository extends Mock
    implements PronunciationRepository {}

void main() {
  const PhrasePracticeRequest request = (
    phrase: 'Guten Morgen',
    language: PracticeLanguage.german,
    explainIn: 'pt',
  );
  const feedback = PronunciationFeedback(
    heard: 'Guten Morgen',
    rating: .good,
    tips: [],
  );
  final recording = Uint8List.fromList([1, 2, 3]);

  late _MockSpeechPlayer player;
  late _MockVoiceRecorder recorder;
  late _MockPronunciationRepository repository;

  setUpAll(() => registerFallbackValue(PracticeLanguage.german));

  setUp(() {
    player = _MockSpeechPlayer();
    recorder = _MockVoiceRecorder();
    repository = _MockPronunciationRepository();
    when(
      () => player.speak(any(), language: any(named: 'language')),
    ).thenAnswer((_) async => true);
    when(player.stop).thenAnswer((_) async {});
    when(recorder.requestPermission).thenAnswer((_) async => true);
    when(recorder.start).thenAnswer((_) async {});
    when(recorder.stop).thenAnswer((_) async => recording);
    when(recorder.cancel).thenAnswer((_) async {});
    when(recorder.dispose).thenAnswer((_) async {});
  });

  PhrasePracticeCubit build() => PhrasePracticeCubit(
    request: request,
    speechPlayer: player,
    recorder: recorder,
    pronunciationRepository: repository,
  );

  void stubCheck(Future<PronunciationFeedback> Function() result) {
    when(
      () => repository.check(
        phrase: 'Guten Morgen',
        language: PracticeLanguage.german,
        recording: recording,
        explainIn: 'pt',
      ),
    ).thenAnswer((_) => result());
  }

  blocTest<PhrasePracticeCubit, PhrasePracticeState>(
    'listen reads the phrase in its language',
    build: build,
    act: (cubit) => cubit.listen(),
    expect: () => <PhrasePracticeState>[],
    verify: (_) =>
        verify(() => player.speak('Guten Morgen', language: 'de-DE')).called(1),
  );

  blocTest<PhrasePracticeCubit, PhrasePracticeState>(
    'listen without a voice says so',
    setUp: () => when(
      () => player.speak(any(), language: any(named: 'language')),
    ).thenAnswer((_) async => false),
    build: build,
    act: (cubit) => cubit.listen(),
    expect: () => [const PhrasePracticeState(isVoiceMissing: true)],
  );

  blocTest<PhrasePracticeCubit, PhrasePracticeState>(
    'recording, then stopping, rates the attempt',
    setUp: () => stubCheck(() async => feedback),
    build: build,
    act: (cubit) async {
      await cubit.toggleRecording();
      await cubit.toggleRecording();
    },
    expect: () => [
      const PhrasePracticeState(step: .recording),
      const PhrasePracticeState(step: .checking),
      const PhrasePracticeState(step: .rated, feedback: feedback),
    ],
    verify: (_) {
      // Stopped first, so its voice isn't recorded.
      verifyInOrder([player.stop, recorder.start]);
    },
  );

  blocTest<PhrasePracticeCubit, PhrasePracticeState>(
    'a denied microphone records nothing',
    setUp: () =>
        when(recorder.requestPermission).thenAnswer((_) async => false),
    build: build,
    act: (cubit) => cubit.toggleRecording(),
    expect: () => [const PhrasePracticeState(isMicrophoneDenied: true)],
    verify: (_) => verifyNever(recorder.start),
  );

  blocTest<PhrasePracticeCubit, PhrasePracticeState>(
    'a failed check keeps the earlier rating and says why',
    build: build,
    seed: () => const PhrasePracticeState(step: .rated, feedback: feedback),
    act: (cubit) async {
      stubCheck(
        () async => throw const QuestionException(QuestionFailure.network),
      );
      await cubit.toggleRecording();
      await cubit.toggleRecording();
    },
    expect: () => [
      const PhrasePracticeState(step: .recording, feedback: feedback),
      const PhrasePracticeState(step: .checking, feedback: feedback),
      const PhrasePracticeState(
        step: .rated,
        feedback: feedback,
        failure: .network,
      ),
    ],
    errors: () => [isA<QuestionException>()],
  );

  blocTest<PhrasePracticeCubit, PhrasePracticeState>(
    'an empty recording goes back without a check',
    setUp: () => when(recorder.stop).thenAnswer((_) async => null),
    build: build,
    act: (cubit) async {
      await cubit.toggleRecording();
      await cubit.toggleRecording();
    },
    expect: () => [
      const PhrasePracticeState(step: .recording),
      const PhrasePracticeState(),
    ],
    verify: (_) => verifyZeroInteractions(repository),
  );

  test('a recording left running stops after the limit', () {
    fakeAsync((async) {
      stubCheck(() async => feedback);
      final PhrasePracticeCubit cubit = build();
      unawaited(cubit.toggleRecording());
      async.flushMicrotasks();
      expect(cubit.state.step, PracticeStep.recording);

      async
        ..elapse(PhrasePracticeCubit.maxRecording)
        ..flushMicrotasks();

      expect(cubit.state.step, PracticeStep.rated);
      unawaited(cubit.close());
      async.flushMicrotasks();
    });
  });

  test('closing releases the recorder and stops the voice', () async {
    await build().close();

    verify(recorder.dispose).called(1);
    verify(player.stop).called(1);
  });
}
