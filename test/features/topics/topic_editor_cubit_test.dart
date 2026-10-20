import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/topics/data/models/custom_topic.dart';
import 'package:mindflow/features/topics/data/models/topic_catalog.dart';
import 'package:mindflow/features/topics/data/repositories/topic_repository.dart';
import 'package:mindflow/features/topics/domain/enums/topic_color.dart';
import 'package:mindflow/features/topics/domain/enums/topic_icon.dart';
import 'package:mindflow/features/topics/presentation/bloc/topic_editor_cubit.dart';
import 'package:mocktail/mocktail.dart';

class _MockTopicRepository extends Mock implements TopicRepository {}

void main() {
  late _MockTopicRepository repository;

  final chess = CustomTopic(
    id: 'topic-1',
    name: 'Chess',
    color: TopicColor.blue,
    icon: TopicIcon.chess,
    createdAt: DateTime(2026, 10, 20),
  );

  setUpAll(() {
    registerFallbackValue(chess);
    registerFallbackValue(TopicColor.blue);
    registerFallbackValue(TopicIcon.menuBook);
  });

  setUp(() {
    repository = _MockTopicRepository();
    when(() => repository.current).thenReturn(TopicCatalog([chess]));
  });

  const taken = {'Music', 'Food', 'Chess'};

  test('a new topic starts with a color no other has', () {
    final cubit = TopicEditorCubit(topicRepository: repository);

    expect(cubit.state.isNew, isTrue);
    expect(cubit.state.color, TopicColor.green);
    expect(cubit.state.canSave, isFalse);
  });

  blocTest<TopicEditorCubit, TopicEditorState>(
    "won't take another topic's name, whatever its case",
    build: () => TopicEditorCubit(topicRepository: repository),
    act: (cubit) async {
      cubit.nameChanged(' music ');
      await cubit.save(takenNames: taken, languageCode: 'en');
    },
    skip: 1,
    expect: () => [
      isA<TopicEditorState>().having(
        (s) => s.error,
        'error',
        TopicEditorError.nameTaken,
      ),
    ],
    verify: (_) => verifyNever(
      () => repository.create(
        name: any(named: 'name'),
        color: any(named: 'color'),
        icon: any(named: 'icon'),
        languageCode: any(named: 'languageCode'),
      ),
    ),
  );

  blocTest<TopicEditorCubit, TopicEditorState>(
    'makes the topic and says so',
    setUp: () => when(
      () => repository.create(
        name: 'Stoicism',
        color: TopicColor.amber,
        icon: TopicIcon.psychology,
        languageCode: 'es',
      ),
    ).thenAnswer((_) async => chess.copyWith(id: 'topic-2', name: 'Stoicism')),
    build: () => TopicEditorCubit(topicRepository: repository),
    act: (cubit) async {
      cubit
        ..nameChanged('Stoicism')
        ..colorSelected(.amber)
        ..iconSelected(.psychology);
      await cubit.save(takenNames: taken, languageCode: 'es');
    },
    skip: 3,
    expect: () => [
      isA<TopicEditorState>().having((s) => s.isSaving, 'isSaving', isTrue),
      isA<TopicEditorState>()
          .having((s) => s.outcome, 'outcome', TopicEditorOutcome.created)
          .having((s) => s.saved?.id, 'saved', 'topic-2'),
    ],
  );

  blocTest<TopicEditorCubit, TopicEditorState>(
    'keeps its own name when only the icon changes',
    setUp: () =>
        when(() => repository.update(any(), languageCode: 'en')).thenAnswer(
          (invocation) async =>
              invocation.positionalArguments.first as CustomTopic,
        ),
    build: () => TopicEditorCubit(topicRepository: repository, topic: chess),
    act: (cubit) async {
      cubit.iconSelected(.extension);
      await cubit.save(takenNames: taken, languageCode: 'en');
    },
    skip: 2,
    expect: () => [
      isA<TopicEditorState>()
          .having((s) => s.outcome, 'outcome', TopicEditorOutcome.updated)
          .having((s) => s.saved?.icon, 'icon', TopicIcon.extension),
    ],
  );

  blocTest<TopicEditorCubit, TopicEditorState>(
    'deletes the topic it edits',
    setUp: () =>
        when(() => repository.delete(chess.interest)).thenAnswer((_) async {}),
    build: () => TopicEditorCubit(topicRepository: repository, topic: chess),
    act: (cubit) => cubit.delete(),
    skip: 1,
    expect: () => [
      isA<TopicEditorState>().having(
        (s) => s.outcome,
        'outcome',
        TopicEditorOutcome.deleted,
      ),
    ],
  );

  blocTest<TopicEditorCubit, TopicEditorState>(
    'reports a failed save',
    setUp: () => when(
      () => repository.update(any(), languageCode: any(named: 'languageCode')),
    ).thenThrow(Exception('disk full')),
    build: () => TopicEditorCubit(topicRepository: repository, topic: chess),
    act: (cubit) => cubit.save(takenNames: taken, languageCode: 'en'),
    skip: 1,
    expect: () => [
      isA<TopicEditorState>()
          .having((s) => s.error, 'error', TopicEditorError.saveFailed)
          .having((s) => s.isSaving, 'isSaving', isFalse),
    ],
    errors: () => [isA<Exception>()],
  );
}
