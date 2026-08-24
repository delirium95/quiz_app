import 'package:flutter/material.dart';

import '../models/question.dart';
import '../models/quiz_result.dart';
import '../services/history_repository.dart';
import '../theme/app_theme.dart';
import '../widgets/fade_up_page_route.dart';
import '../widgets/quiz_backdrop.dart';
import 'history_screen.dart';
import 'quiz_screen.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({
    required this.result,
    required this.questions,
    required this.selectedAnswers,
    required this.historyRepository,
    super.key,
  });

  final QuizResult result;
  final List<QuizQuestion> questions;
  final List<int> selectedAnswers;
  final HistoryRepository historyRepository;

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  @override
  void initState() {
    super.initState();
    _saveResult();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Home',
          onPressed: _goHome,
          icon: const Icon(Icons.home_rounded),
        ),
        title: const Text(
          'Your result',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        actions: [
          IconButton(
            tooltip: 'Quiz history',
            onPressed: _openHistory,
            icon: const Icon(Icons.history_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: QuizBackdrop(
        child: SafeArea(
          top: false,
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 650),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _ScoreCard(result: widget.result),
                    const SizedBox(height: 20),
                    _AnswerReview(
                      questions: widget.questions,
                      selectedAnswers: widget.selectedAnswers,
                    ),
                    const SizedBox(height: 24),
                    FilledButton.icon(
                      onPressed: _tryAgain,
                      icon: const Icon(Icons.replay_rounded),
                      label: const Text('Try again'),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      onPressed: _goHome,
                      child: const Text('Back to home'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _saveResult() async {
    try {
      await widget.historyRepository.saveResult(widget.result);
    } on Exception {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('The result could not be saved.')),
      );
    }
  }

  void _tryAgain() {
    Navigator.of(context).pushReplacement(
      FadeUpPageRoute<void>(
        builder: (_) => QuizScreen(
          historyRepository: widget.historyRepository,
          questions: widget.questions,
        ),
      ),
    );
  }

  void _goHome() {
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  void _openHistory() {
    Navigator.of(context).push(
      FadeUpPageRoute<void>(
        builder: (_) =>
            HistoryScreen(historyRepository: widget.historyRepository),
      ),
    );
  }
}

class _ScoreCard extends StatelessWidget {
  const _ScoreCard({required this.result});

  final QuizResult result;

  @override
  Widget build(BuildContext context) {
    final message = switch (result.percentage) {
      >= 88 => 'Outstanding!',
      >= 63 => 'Great job!',
      >= 38 => 'Nice effort!',
      _ => 'Keep learning!',
    };

    return Container(
      padding: const EdgeInsets.fromLTRB(24, 30, 24, 26),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.border),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12202033),
            blurRadius: 30,
            offset: Offset(0, 14),
          ),
        ],
      ),
      child: Column(
        children: [
          _AnimatedScoreRing(result: result),
          const SizedBox(height: 22),
          Text(message, style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          Text(
            'You answered ${result.correctAnswers} of ${result.totalQuestions} questions correctly.',
            textAlign: TextAlign.center,
            style: Theme.of(context)
                .textTheme
                .bodyLarge
                ?.copyWith(color: AppColors.muted),
          ),
        ],
      ),
    );
  }
}

class _AnimatedScoreRing extends StatelessWidget {
  const _AnimatedScoreRing({required this.result});

  final QuizResult result;

  @override
  Widget build(BuildContext context) {
    final target = result.percentage / 100;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: target),
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return SizedBox(
          width: 148,
          height: 148,
          child: Stack(
            alignment: Alignment.center,
            children: [
              SizedBox.expand(
                child: CircularProgressIndicator(
                  value: value,
                  strokeWidth: 12,
                  backgroundColor: const Color(0xFFEAE7F5),
                  color: AppColors.primary,
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${result.correctAnswers} / ${result.totalQuestions}',
                    style: const TextStyle(
                      color: AppColors.ink,
                      fontSize: 27,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    '${(value * 100).round()}%',
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _AnswerReview extends StatelessWidget {
  const _AnswerReview({required this.questions, required this.selectedAnswers});

  final List<QuizQuestion> questions;
  final List<int> selectedAnswers;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: const BorderSide(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
        childrenPadding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
        leading: const Icon(
          Icons.fact_check_outlined,
          color: AppColors.primary,
        ),
        title: const Text(
          'Review answers',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        subtitle: const Text('See what you got right and wrong'),
        children: [
          for (var index = 0; index < questions.length; index++)
            _ReviewItem(
              number: index + 1,
              question: questions[index],
              selectedAnswer: selectedAnswers[index],
            ),
        ],
      ),
    );
  }
}

class _ReviewItem extends StatelessWidget {
  const _ReviewItem({
    required this.number,
    required this.question,
    required this.selectedAnswer,
  });

  final int number;
  final QuizQuestion question;
  final int selectedAnswer;

  @override
  Widget build(BuildContext context) {
    final isCorrect = selectedAnswer == question.correctAnswerIndex;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isCorrect ? AppColors.successSurface : AppColors.errorSurface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                isCorrect ? Icons.check_circle_rounded : Icons.cancel_rounded,
                color: isCorrect ? AppColors.success : AppColors.error,
                size: 21,
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Text(
                  '$number. ${question.prompt}',
                  style: const TextStyle(
                    color: AppColors.ink,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            isCorrect
                ? 'Your answer: ${question.options[selectedAnswer]}'
                : 'Correct answer: ${question.options[question.correctAnswerIndex]}',
            style: TextStyle(
              color: isCorrect ? AppColors.success : AppColors.error,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 5),
          Text(question.explanation),
        ],
      ),
    );
  }
}
