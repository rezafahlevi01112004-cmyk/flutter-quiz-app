import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/score_model.dart';

class ScoreRepository {
  static const String _scoresKey = 'high_scores';
  static const int _maxScores = 10;

  Future<List<Score>> getHighScores() async {
    final prefs = await SharedPreferences.getInstance();
    final scoresJson = prefs.getStringList(_scoresKey) ?? [];
    
    return scoresJson
        .map((json) => Score.fromMap(jsonDecode(json)))
        .toList();
  }

  Future<void> saveScore(Score score) async {
    final prefs = await SharedPreferences.getInstance();
    List<Score> scores = await getHighScores();
    
    scores.add(score);
    
    // Urutkan berdasarkan score tertinggi
    scores.sort((a, b) => b.score.compareTo(a.score));
    
    // Hanya simpan 10 tertinggi
    if (scores.length > _maxScores) {
      scores = scores.sublist(0, _maxScores);
    }
    
    // Simpan kembali
    final scoresJson = scores
        .map((score) => jsonEncode(score.toMap()))
        .toList();
    
    await prefs.setStringList(_scoresKey, scoresJson);
  }

  Future<void> clearScores() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_scoresKey);
  }

  Future<int> getHighestScore() async {
    final scores = await getHighScores();
    if (scores.isEmpty) return 0;
    return scores.first.score;
  }

  Future<int> getTotalQuizzes() async {
    final scores = await getHighScores();
    return scores.length;
  }
}