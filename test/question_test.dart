import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_app/models/question.dart';

void main() {
  group('calculateScore', () {
    const questions = [
      QuizQuestion(
        id: 'one',
        prompt: 'First?',
        options: ['A', 'B'],
        correctAnswerIndex: 0,
        explanation: 'A is correct.',
      ),
      QuizQuestion(
        id: 'two',
        prompt: 'Second?',
        options: ['A', 'B'],
        correctAnswerIndex: 1,
        explanation: 'B is correct.',
      ),
    ];

    test('counts correct answers', () {
      expect(calculateScore(questions, [0, 0]), 1);
      expect(calculateScore(questions, [0, 1]), 2);
    });

    test('handles an incomplete answer list', () {
      expect(calculateScore(questions, [0]), 1);
      expect(calculateScore(questions, []), 0);
    });
  });
}
