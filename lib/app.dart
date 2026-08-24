import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'services/history_repository.dart';
import 'theme/app_theme.dart';

class QuizApp extends StatelessWidget {
  const QuizApp({super.key, this.historyRepository});

  final HistoryRepository? historyRepository;

  @override
  Widget build(BuildContext context) {
    final repository =
        historyRepository ?? SharedPreferencesHistoryRepository();

    return MaterialApp(
      title: 'Quick Quiz',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: HomeScreen(historyRepository: repository),
    );
  }
}
