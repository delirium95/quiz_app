import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_app/models/quiz_result.dart';

void main() {
  test('QuizResult converts to and from JSON', () {
    final completedAt = DateTime.utc(2026, 8, 24, 10, 30);
    final result = QuizResult(
      id: 'result-1',
      correctAnswers: 6,
      totalQuestions: 8,
      completedAt: completedAt,
    );

    final restored = QuizResult.fromJson(result.toJson());

    expect(restored.id, result.id);
    expect(restored.correctAnswers, 6);
    expect(restored.totalQuestions, 8);
    expect(restored.completedAt, completedAt);
    expect(restored.percentage, 75);
  });

  test('QuizResult returns zero percent when no questions exist', () {
    final result = QuizResult.create(correctAnswers: 0, totalQuestions: 0);

    expect(result.percentage, 0);
  });
}
