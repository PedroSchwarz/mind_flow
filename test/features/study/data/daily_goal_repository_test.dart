import 'package:flutter_test/flutter_test.dart';
import 'package:mindflow/features/study/data/repositories/daily_goal_repository.dart';
import 'package:mindflow/features/study/domain/enums/daily_goal.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockPreferences extends Mock implements SharedPreferencesAsync {}

void main() {
  late _MockPreferences preferences;
  late DailyGoalRepository repository;

  setUp(() {
    preferences = _MockPreferences();
    repository = DailyGoalRepository(preferences: preferences);
    when(() => preferences.setString(any(), any())).thenAnswer((_) async {});
    when(() => preferences.remove(any())).thenAnswer((_) async {});
  });

  tearDown(() => repository.dispose());

  void stored(String? name) => when(
    () => preferences.getString(DailyGoalRepository.goalKey),
  ).thenAnswer((_) async => name);

  test('starts casual when nothing was saved', () async {
    stored(null);

    expect(await repository.load(), DailyGoal.casual);
  });

  test('loads and publishes the stored goal', () async {
    stored('serious');

    expect(await repository.load(), DailyGoal.serious);
    expect(repository.goal.value, DailyGoal.serious);
  });

  test('an unknown stored goal falls back to the initial one', () async {
    stored('extreme');

    expect(await repository.load(), DailyGoal.initial);
  });

  test('save stores and publishes it', () async {
    await repository.save(DailyGoal.regular);

    verify(() => preferences.setString(DailyGoalRepository.goalKey, 'regular'));
    expect(repository.currentGoal, DailyGoal.regular);
  });

  test('clear goes back to the initial goal', () async {
    await repository.save(DailyGoal.serious);

    await repository.clear();

    verify(() => preferences.remove(DailyGoalRepository.goalKey));
    expect(repository.currentGoal, DailyGoal.initial);
  });
}
