import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/quiz_result.dart';

abstract class HistoryRepository {
  Future<List<QuizResult>> loadResults();

  Future<void> saveResult(QuizResult result);

  Future<void> clearResults();
}

class SharedPreferencesHistoryRepository implements HistoryRepository {
  static const _historyKey = 'quiz_result_history';
  static const _maximumStoredResults = 50;

  @override
  Future<List<QuizResult>> loadResults() async {
    final preferences = await SharedPreferences.getInstance();
    final storedResults = preferences.getStringList(_historyKey) ?? const [];
    final results = <QuizResult>[];

    for (final storedResult in storedResults) {
      try {
        final decoded = jsonDecode(storedResult);
        if (decoded is Map<String, dynamic>) {
          results.add(QuizResult.fromJson(decoded));
        } else if (decoded is Map) {
          results.add(QuizResult.fromJson(Map<String, dynamic>.from(decoded)));
        }
      } on FormatException {
        // Ignore a damaged entry while preserving the rest of the history.
      }
    }

    results.sort((a, b) => b.completedAt.compareTo(a.completedAt));
    return results;
  }

  @override
  Future<void> saveResult(QuizResult result) async {
    final preferences = await SharedPreferences.getInstance();
    final results = await loadResults();
    results.removeWhere((item) => item.id == result.id);
    results.insert(0, result);

    final encodedResults = results
        .take(_maximumStoredResults)
        .map((item) => jsonEncode(item.toJson()))
        .toList(growable: false);

    await preferences.setStringList(_historyKey, encodedResults);
  }

  @override
  Future<void> clearResults() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.remove(_historyKey);
  }
}
