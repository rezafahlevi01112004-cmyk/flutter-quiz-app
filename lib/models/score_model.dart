class Score {
  final String playerName;
  final int score;
  final int correctAnswers;
  final int totalQuestions;
  final DateTime dateTime;
  final int timeTaken;
  final double accuracy;

  Score({
    required this.playerName,
    required this.score,
    required this.correctAnswers,
    required this.totalQuestions,
    required this.dateTime,
    required this.timeTaken,
    required this.accuracy,
  });

  Map<String, dynamic> toMap() {
    return {
      'playerName': playerName,
      'score': score,
      'correctAnswers': correctAnswers,
      'totalQuestions': totalQuestions,
      'dateTime': dateTime.toIso8601String(),
      'timeTaken': timeTaken,
      'accuracy': accuracy,
    };
  }

  factory Score.fromMap(Map<String, dynamic> map) {
    return Score(
      playerName: map['playerName'],
      score: map['score'],
      correctAnswers: map['correctAnswers'],
      totalQuestions: map['totalQuestions'],
      dateTime: DateTime.parse(map['dateTime']),
      timeTaken: map['timeTaken'],
      accuracy: map['accuracy'].toDouble(),
    );
  }
}