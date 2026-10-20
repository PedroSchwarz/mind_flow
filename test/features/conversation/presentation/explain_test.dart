import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/app/design_system/app_theme.dart';
import 'package:mindflow/app/locator/locator.dart';
import 'package:mindflow/features/conversation/data/exceptions/question_exception.dart';
import 'package:mindflow/features/conversation/data/models/conversation.dart';
import 'package:mindflow/features/conversation/data/repositories/conversation_repository.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/conversation/presentation/explain/bloc/explain_cubit.dart';
import 'package:mindflow/features/conversation/presentation/explain/widgets/explainable_markdown.dart';
import 'package:mindflow/features/study/data/repositories/study_repository.dart';
import 'package:mindflow/features/user/domain/models/user_interest.dart';
import 'package:mindflow/l10n/l10n.dart';
import 'package:mocktail/mocktail.dart';

class _MockConversationRepository extends Mock
    implements ConversationRepository {}

class _MockStudyRepository extends Mock implements StudyRepository {}

void main() {
  const ExplainRequest request = (
    phrase: '  the\nmedian ',
    passage: 'The median is the middle value.',
    conversationId: 'c-1',
    level: LearningLevel.beginner,
    interest: UserInterest.technology,
  );

  late _MockConversationRepository conversations;
  late _MockStudyRepository study;

  setUp(() {
    conversations = _MockConversationRepository();
    study = _MockStudyRepository();
    when(
      () => study.addCard(
        front: any(named: 'front'),
        back: any(named: 'back'),
        conversationId: any(named: 'conversationId'),
        interest: any(named: 'interest'),
      ),
    ).thenAnswer((_) async {});
  });

  void stubExplain(Future<String> Function() result) {
    when(
      () => conversations.explain(
        'the median',
        passage: request.passage,
        level: LearningLevel.beginner,
        interest: UserInterest.technology,
        onPartial: any(named: 'onPartial'),
      ),
    ).thenAnswer((invocation) {
      final onPartial =
          invocation.namedArguments[#onPartial] as PartialAnswerCallback?;
      onPartial?.call('The middle');
      return result();
    });
  }

  ExplainCubit build() => ExplainCubit(
    conversationRepository: conversations,
    studyRepository: study,
  );

  group('phraseOf', () {
    test('collapses whitespace', () {
      expect(ExplainCubit.phraseOf('  a\n\n b\tc '), 'a b c');
    });

    test('cuts long selections', () {
      final String phrase = ExplainCubit.phraseOf('word ' * 100);

      expect(
        phrase.length,
        lessThanOrEqualTo(ExplainCubit.maxPhraseLength + 1),
      );
      expect(phrase, endsWith('…'));
    });
  });

  blocTest<ExplainCubit, ExplainState>(
    'explains the phrase as it is written',
    setUp: () => stubExplain(() async => 'The middle value.'),
    build: build,
    act: (cubit) => cubit.start(request),
    expect: () => const [
      ExplainState(phrase: 'the median'),
      ExplainState(phrase: 'the median', explanation: 'The middle'),
      ExplainState(
        phrase: 'the median',
        explanation: 'The middle value.',
        isDone: true,
      ),
    ],
  );

  blocTest<ExplainCubit, ExplainState>(
    'a failure can be retried',
    setUp: () {
      var attempts = 0;
      stubExplain(() async {
        if (attempts++ == 0) {
          throw const QuestionException(QuestionFailure.network);
        }
        return 'The middle value.';
      });
    },
    build: build,
    act: (cubit) async {
      await cubit.start(request);
      await cubit.retry();
    },
    verify: (cubit) {
      expect(cubit.state.isDone, isTrue);
      expect(cubit.state.failure, isNull);
    },
    errors: () => [isA<QuestionException>()],
  );

  blocTest<ExplainCubit, ExplainState>(
    'saves the phrase and its explanation as a card, once',
    setUp: () => stubExplain(() async => 'The middle value.'),
    build: build,
    act: (cubit) async {
      await cubit.start(request);
      await cubit.saveCard();
      await cubit.saveCard();
    },
    skip: 3,
    expect: () => const [
      ExplainState(
        phrase: 'the median',
        explanation: 'The middle value.',
        isDone: true,
        cardStatus: ExplainCardStatus.saving,
      ),
      ExplainState(
        phrase: 'the median',
        explanation: 'The middle value.',
        isDone: true,
        cardStatus: ExplainCardStatus.saved,
      ),
    ],
    verify: (_) => verify(
      () => study.addCard(
        front: 'the median',
        back: 'The middle value.',
        conversationId: 'c-1',
        interest: UserInterest.technology,
      ),
    ).called(1),
  );

  test('no card before the explanation is done', () {
    expect(const ExplainState(phrase: 'p').canSaveCard, isFalse);
  });

  group('in an answer', () {
    late Completer<String> explanation;

    setUp(() {
      when(
        () => conversations.explain(
          any(),
          passage: any(named: 'passage'),
          level: any(named: 'level'),
          interest: any(named: 'interest'),
          onPartial: any(named: 'onPartial'),
        ),
      ).thenAnswer((_) => explanation.future);
      locator.registerFactory<ExplainCubit>(build);
    });

    tearDown(locator.reset);

    Future<void> pump(WidgetTester tester, {ValueChanged<String>? onAsk}) {
      // Made inside the test's fake async zone, so completing it is seen by
      // the next pump.
      explanation = Completer();
      return tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: ExplainableMarkdown(
              data: 'The median is the middle value.',
              conversation: Conversation(
                id: 'c-1',
                interest: UserInterest.technology,
                question: 'Q',
                answer: 'The median is the middle value.',
                createdAt: DateTime(2026),
                level: LearningLevel.beginner,
              ),
              onAsk: onAsk,
            ),
          ),
        ),
      );
    }

    /// Long-presses a word: it's selected and the menu opens.
    Future<void> selectWord(WidgetTester tester) async {
      await tester.longPress(find.textContaining('median'));
      await tester.pumpAndSettle();
    }

    testWidgets('a selection offers Explain, which opens the sheet', (
      tester,
    ) async {
      await pump(tester);
      await selectWord(tester);

      await tester.tap(find.text('Explain'));
      // Frames, not settle: the "Explaining…" shimmer runs until it's done.
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text('Explaining…'), findsOneWidget);
      verify(
        () => conversations.explain(
          any(),
          passage: 'The median is the middle value.',
          level: LearningLevel.beginner,
          interest: UserInterest.technology,
          onPartial: any(named: 'onPartial'),
        ),
      ).called(1);

      explanation.complete('The middle value of sorted data.');
      await tester.pumpAndSettle();
      expect(find.text('The middle value of sorted data.'), findsOneWidget);
      expect(find.text('Save as card'), findsOneWidget);
    });

    testWidgets('asking hands a question to the thread', (tester) async {
      final List<String> asked = [];
      await pump(tester, onAsk: asked.add);
      await selectWord(tester);
      await tester.tap(find.text('Explain'));
      explanation.complete('Middle.');
      await tester.pumpAndSettle();

      await tester.tap(find.text('Ask in the thread'));
      await tester.pumpAndSettle();

      expect(asked, hasLength(1));
      expect(asked.single, startsWith('Explain “'));
      expect(find.text('Middle.'), findsNothing);
    });
  });
}
