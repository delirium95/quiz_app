import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_app/models/quiz_result.dart';
import 'package:quiz_app/services/history_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('saves results in newest-first order', () async {
    final repository = SharedPreferencesHistoryRepository();
    final olderResult = QuizResult.create(
      correctAnswers: 3,
      totalQuestions: 8,
      completedAt: DateTime.utc(2026, 8, 23),
    );
    final newerResult = QuizResult.create(
      correctAnswers: 7,
      totalQuestions: 8,
      completedAt: DateTime.utc(2026, 8, 24),
    );

    await repository.saveResult(olderResult);
    await repository.saveResult(newerResult);
    final results = await repository.loadResults();

    expect(results, hasLength(2));
    expect(results.first.id, newerResult.id);
    expect(results.last.id, olderResult.id);
  });

  test('clears all saved results', () async {
    final repository = SharedPreferencesHistoryRepository();
    await repository.saveResult(
      QuizResult.create(correctAnswers: 5, totalQuestions: 8),
    );

    await repository.clearResults();

    expect(await repository.loadResults(), isEmpty);
  });
}
