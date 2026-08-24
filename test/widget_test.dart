import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_app/app.dart';
import 'package:quiz_app/data/questions.dart';
import 'package:quiz_app/models/quiz_result.dart';
import 'package:quiz_app/services/history_repository.dart';

void main() {
  testWidgets('completes a perfect quiz and saves the result', (tester) async {
    final repository = _MemoryHistoryRepository();
    await tester.pumpWidget(QuizApp(historyRepository: repository));

    expect(find.text('Ready to test\nyour knowledge?'), findsOneWidget);
    await tester.tap(find.text('Start quiz'));
    await tester.pumpAndSettle();

    for (final question in quizQuestions) {
      final correctAnswer = question.options[question.correctAnswerIndex];
      final answerFinder = find.text(correctAnswer);
      await tester.ensureVisible(answerFinder);
      await tester.tap(answerFinder);
      await tester.pump(const Duration(milliseconds: 750));
      await tester.pumpAndSettle();
    }

    expect(find.text('8 / 8'), findsOneWidget);
    expect(find.text('Outstanding!'), findsOneWidget);
    expect(repository.results, hasLength(1));
    expect(repository.results.single.correctAnswers, 8);
  });

  testWidgets('opens an empty result history', (tester) async {
    final repository = _MemoryHistoryRepository();
    await tester.pumpWidget(QuizApp(historyRepository: repository));

    final historyButton = find.text('View result history');
    await tester.ensureVisible(historyButton);
    await tester.tap(historyButton);
    await tester.pumpAndSettle();

    expect(find.text('No results yet'), findsOneWidget);
  });
}

class _MemoryHistoryRepository implements HistoryRepository {
  final List<QuizResult> results = [];

  @override
  Future<void> clearResults() async => results.clear();

  @override
  Future<List<QuizResult>> loadResults() async => List.of(results);

  @override
  Future<void> saveResult(QuizResult result) async {
    results.insert(0, result);
  }
}
