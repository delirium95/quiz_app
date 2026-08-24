import 'package:flutter/material.dart';

import '../data/questions.dart';
import '../models/question.dart';
import '../models/quiz_result.dart';
import '../services/history_repository.dart';
import '../theme/app_theme.dart';
import '../widgets/fade_up_page_route.dart';
import '../widgets/quiz_backdrop.dart';
import '../widgets/quiz_option_tile.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({
    required this.historyRepository,
    this.questions = quizQuestions,
    super.key,
  }) : assert(questions.length > 0);

  final HistoryRepository historyRepository;
  final List<QuizQuestion> questions;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _questionIndex = 0;
  int? _selectedAnswer;
  bool _answerIsLocked = false;
  final List<int> _selectedAnswers = [];

  QuizQuestion get _currentQuestion => widget.questions[_questionIndex];

  @override
  Widget build(BuildContext context) {
    final progress = (_questionIndex + 1) / widget.questions.length;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Exit quiz',
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.close_rounded),
        ),
        title: Text(
          'Question ${_questionIndex + 1} of ${widget.questions.length}',
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 18),
            child: Center(
              child: Text(
                '${(progress * 100).round()}%',
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
      body: QuizBackdrop(
        child: SafeArea(
          top: false,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
                child: Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: TweenAnimationBuilder<double>(
                        tween: Tween<double>(begin: 0, end: progress),
                        duration: const Duration(milliseconds: 420),
                        curve: Curves.easeOutCubic,
                        builder: (context, value, child) {
                          return LinearProgressIndicator(
                            value: value,
                            minHeight: 8,
                            backgroundColor: const Color(0xFFE5E2F3),
                            color: AppColors.primary,
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 26),
                    Expanded(
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 380),
                        switchInCurve: Curves.easeOutCubic,
                        switchOutCurve: Curves.easeInCubic,
                        transitionBuilder: (child, animation) {
                          return FadeTransition(
                            opacity: animation,
                            child: SlideTransition(
                              position: Tween<Offset>(
                                begin: const Offset(0.08, 0),
                                end: Offset.zero,
                              ).animate(animation),
                              child: child,
                            ),
                          );
                        },
                        child: _QuestionContent(
                          key: ValueKey(_currentQuestion.id),
                          question: _currentQuestion,
                          selectedAnswer: _selectedAnswer,
                          answerIsLocked: _answerIsLocked,
                          onAnswerSelected: _selectAnswer,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 180),
                      child: _answerIsLocked
                          ? Text(
                              _selectedAnswer ==
                                      _currentQuestion.correctAnswerIndex
                                  ? 'Correct! Moving to the next question…'
                                  : 'Good try! Moving to the next question…',
                              key: const ValueKey('feedback'),
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: _selectedAnswer ==
                                        _currentQuestion.correctAnswerIndex
                                    ? AppColors.success
                                    : AppColors.error,
                                fontWeight: FontWeight.w700,
                              ),
                            )
                          : const Text(
                              'Select one answer to continue',
                              key: ValueKey('instruction'),
                              style: TextStyle(color: AppColors.muted),
                            ),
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

  Future<void> _selectAnswer(int answerIndex) async {
    if (_answerIsLocked) {
      return;
    }

    setState(() {
      _selectedAnswer = answerIndex;
      _answerIsLocked = true;
      _selectedAnswers.add(answerIndex);
    });

    await Future<void>.delayed(const Duration(milliseconds: 720));
    if (!mounted) {
      return;
    }

    if (_questionIndex == widget.questions.length - 1) {
      final answers = List<int>.unmodifiable(_selectedAnswers);
      final result = QuizResult.create(
        correctAnswers: calculateScore(widget.questions, answers),
        totalQuestions: widget.questions.length,
      );

      await Navigator.of(context).pushReplacement(
        FadeUpPageRoute<void>(
          builder: (_) => ResultScreen(
            result: result,
            questions: widget.questions,
            selectedAnswers: answers,
            historyRepository: widget.historyRepository,
          ),
        ),
      );
      return;
    }

    setState(() {
      _questionIndex++;
      _selectedAnswer = null;
      _answerIsLocked = false;
    });
  }
}

class _QuestionContent extends StatelessWidget {
  const _QuestionContent({
    required this.question,
    required this.selectedAnswer,
    required this.answerIsLocked,
    required this.onAnswerSelected,
    super.key,
  });

  final QuizQuestion question;
  final int? selectedAnswer;
  final bool answerIsLocked;
  final ValueChanged<int> onAnswerSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.border),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x0D202033),
                  blurRadius: 24,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0EDFF),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'GENERAL KNOWLEDGE',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  question.prompt,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          for (var index = 0; index < question.options.length; index++) ...[
            QuizOptionTile(
              index: index,
              label: question.options[index],
              isSelected: selectedAnswer == index,
              isCorrect: question.correctAnswerIndex == index,
              showFeedback: answerIsLocked,
              onTap: answerIsLocked ? null : () => onAnswerSelected(index),
            ),
            if (index != question.options.length - 1)
              const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}
