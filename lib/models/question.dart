class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.prompt,
    required this.options,
    required this.correctAnswerIndex,
    required this.explanation,
  }) : assert(correctAnswerIndex >= 0);

  final String id;
  final String prompt;
  final List<String> options;
  final int correctAnswerIndex;
  final String explanation;
}

int calculateScore(List<QuizQuestion> questions, List<int> selectedAnswers) {
  final answeredQuestionCount = questions.length < selectedAnswers.length
      ? questions.length
      : selectedAnswers.length;
  var score = 0;

  for (var index = 0; index < answeredQuestionCount; index++) {
    if (questions[index].correctAnswerIndex == selectedAnswers[index]) {
      score++;
    }
  }

  return score;
}
