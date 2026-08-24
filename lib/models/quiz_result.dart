class QuizResult {
  const QuizResult({
    required this.id,
    required this.correctAnswers,
    required this.totalQuestions,
    required this.completedAt,
  });

  factory QuizResult.create({
    required int correctAnswers,
    required int totalQuestions,
    DateTime? completedAt,
  }) {
    final completionTime = completedAt ?? DateTime.now();
    return QuizResult(
      id: completionTime.microsecondsSinceEpoch.toString(),
      correctAnswers: correctAnswers,
      totalQuestions: totalQuestions,
      completedAt: completionTime,
    );
  }

  factory QuizResult.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    final correctAnswers = json['correctAnswers'];
    final totalQuestions = json['totalQuestions'];
    final completedAt = json['completedAt'];

    if (id is! String ||
        correctAnswers is! int ||
        totalQuestions is! int ||
        completedAt is! String) {
      throw const FormatException('Invalid quiz result data');
    }

    return QuizResult(
      id: id,
      correctAnswers: correctAnswers,
      totalQuestions: totalQuestions,
      completedAt: DateTime.parse(completedAt),
    );
  }

  final String id;
  final int correctAnswers;
  final int totalQuestions;
  final DateTime completedAt;

  int get percentage {
    if (totalQuestions == 0) {
      return 0;
    }
    return ((correctAnswers / totalQuestions) * 100).round();
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'correctAnswers': correctAnswers,
        'totalQuestions': totalQuestions,
        'completedAt': completedAt.toIso8601String(),
      };
}
