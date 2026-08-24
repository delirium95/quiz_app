import 'package:flutter/material.dart';

import '../data/questions.dart';
import '../services/history_repository.dart';
import '../theme/app_theme.dart';
import '../widgets/brand_mark.dart';
import '../widgets/fade_up_page_route.dart';
import '../widgets/quiz_backdrop.dart';
import 'history_screen.dart';
import 'quiz_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({required this.historyRepository, super.key});

  final HistoryRepository historyRepository;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: QuizBackdrop(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 28),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Align(
                      alignment: Alignment.centerRight,
                      child: IconButton.filledTonal(
                        tooltip: 'Quiz history',
                        onPressed: () => _openHistory(context),
                        icon: const Icon(Icons.history_rounded),
                      ),
                    ),
                    const SizedBox(height: 38),
                    const Align(
                      alignment: Alignment.center,
                      child: BrandMark(),
                    ),
                    const SizedBox(height: 36),
                    Text(
                      'Ready to test\nyour knowledge?',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Choose an answer, get instant feedback, and see how high you can score.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context)
                          .textTheme
                          .bodyLarge
                          ?.copyWith(color: AppColors.muted),
                    ),
                    const SizedBox(height: 32),
                    const _QuizInfoCard(),
                    const SizedBox(height: 28),
                    FilledButton.icon(
                      onPressed: () => _startQuiz(context),
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: const Text('Start quiz'),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () => _openHistory(context),
                      icon: const Icon(Icons.history_rounded),
                      label: const Text('View result history'),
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

  void _startQuiz(BuildContext context) {
    Navigator.of(context).push(
      FadeUpPageRoute<void>(
        builder: (_) => QuizScreen(historyRepository: historyRepository),
      ),
    );
  }

  void _openHistory(BuildContext context) {
    Navigator.of(context).push(
      FadeUpPageRoute<void>(
        builder: (_) => HistoryScreen(historyRepository: historyRepository),
      ),
    );
  }
}

class _QuizInfoCard extends StatelessWidget {
  const _QuizInfoCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D202033),
            blurRadius: 24,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _InfoItem(
              icon: Icons.quiz_outlined,
              value: quizQuestions.length.toString(),
              label: 'questions',
            ),
          ),
          Container(width: 1, height: 44, color: AppColors.border),
          const Expanded(
            child: _InfoItem(
              icon: Icons.timer_outlined,
              value: '2 min',
              label: 'average time',
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  const _InfoItem({
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 24, color: AppColors.primary),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: const TextStyle(
                color: AppColors.ink,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              label,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(fontSize: 12),
            ),
          ],
        ),
      ],
    );
  }
}
