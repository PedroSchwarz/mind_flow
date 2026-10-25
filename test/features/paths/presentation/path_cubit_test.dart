import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/conversation/data/exceptions/question_exception.dart';
import 'package:mindflow/features/conversation/domain/enums/learning_level.dart';
import 'package:mindflow/features/paths/data/models/learning_path.dart';
import 'package:mindflow/features/paths/data/repositories/path_repository.dart';
import 'package:mindflow/features/paths/presentation/bloc/path_cubit.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';

class _MockPathRepository extends Mock implements PathRepository {}

void main() {
  const PathRequest request = (
    goal: 'Statistics',
    interest: null,
    level: LearningLevel.student,
    practiceLanguage: null,
  );
  final path = LearningPath(
    id: 'p-1',
    goal: 'Statistics',
    title: 'Statistics basics',
    summary: 'From averages to tests.',
    interest: null,
    level: LearningLevel.student,
    createdAt: DateTime(2026),
    steps: const [
      PathStep(id: 's-1', title: 'Averages', objective: 'Use them.'),
    ],
  );

  late _MockPathRepository repository;
  late BehaviorSubject<LearningPath?> paths;

  setUp(() {
    repository = _MockPathRepository();
    paths = BehaviorSubject.seeded(path);
    when(() => repository.watch('p-1')).thenAnswer((_) => paths.stream);
    when(() => repository.delete('p-1')).thenAnswer((_) async {});
  });

  tearDown(() => paths.close());

  PathCubit build() => PathCubit(pathRepository: repository);

  blocTest<PathCubit, PathState>(
    'open follows the path until it is deleted',
    build: build,
    act: (cubit) async {
      cubit.open('p-1');
      await Future<void>.delayed(Duration.zero);
      paths.add(null);
    },
    expect: () => [
      PathState(isLoaded: true, path: path),
      const PathState(isLoaded: true),
    ],
  );

  blocTest<PathCubit, PathState>(
    'create plans the path, then follows it',
    setUp: () =>
        when(() => repository.create(request)).thenAnswer((_) async => path),
    build: build,
    act: (cubit) => cubit.create(request),
    expect: () => [
      const PathState(isCreating: true),
      PathState(isLoaded: true, path: path),
    ],
    verify: (_) => verify(() => repository.watch('p-1')).called(1),
  );

  blocTest<PathCubit, PathState>(
    'a failed plan can be retried',
    setUp: () {
      var attempts = 0;
      when(() => repository.create(request)).thenAnswer((_) async {
        if (attempts++ == 0) {
          throw const QuestionException(QuestionFailure.network);
        }
        return path;
      });
    },
    build: build,
    act: (cubit) async {
      await cubit.create(request);
      await cubit.retry();
    },
    expect: () => [
      const PathState(isCreating: true),
      const PathState(failure: QuestionFailure.network),
      const PathState(isCreating: true),
      PathState(isLoaded: true, path: path),
    ],
    errors: () => [isA<QuestionException>()],
  );

  blocTest<PathCubit, PathState>(
    'delete marks the page to close',
    build: build,
    seed: () => PathState(isLoaded: true, path: path),
    act: (cubit) => cubit.delete(),
    expect: () => [PathState(isLoaded: true, path: path, isDeleted: true)],
    verify: (_) => verify(() => repository.delete('p-1')).called(1),
  );
}
