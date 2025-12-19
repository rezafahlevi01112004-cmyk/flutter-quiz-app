import 'package:flutter/material.dart';
import '../data/questions.dart';
import '../data/score_repository.dart';
import '../models/score_model.dart';

class QuizScreen extends StatefulWidget {
  final String playerName;
  final VoidCallback onQuizCompleted;
  
  const QuizScreen({
    super.key,
    required this.playerName,
    required this.onQuizCompleted,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  int _correctAnswers = 0;
  final List<int?> _userAnswers = List.filled(computerQuestions.length, null);
  bool _quizCompleted = false;
  DateTime _startTime = DateTime.now();
  final ScoreRepository _scoreRepository = ScoreRepository();

  void _answerQuestion(int selectedIndex) {
    setState(() {
      _userAnswers[_currentQuestionIndex] = selectedIndex;
      
      final currentQuestion = computerQuestions[_currentQuestionIndex];
      if (selectedIndex == currentQuestion.correctAnswerIndex) {
        _score += currentQuestion.points;
        _correctAnswers++;
      }
      
      if (_currentQuestionIndex < computerQuestions.length - 1) {
        _currentQuestionIndex++;
      } else {
        _completeQuiz();
      }
    });
  }

  void _goToQuestion(int index) {
    setState(() {
      _currentQuestionIndex = index;
    });
  }

  void _completeQuiz() {
    setState(() {
      _quizCompleted = true;
    });
    
    final endTime = DateTime.now();
    final timeTaken = endTime.difference(_startTime).inSeconds;
    final accuracy = (_correctAnswers / computerQuestions.length) * 100;
    
    final score = Score(
      playerName: widget.playerName,
      score: _score,
      correctAnswers: _correctAnswers,
      totalQuestions: computerQuestions.length,
      dateTime: endTime,
      timeTaken: timeTaken,
      accuracy: accuracy,
    );
    
    _scoreRepository.saveScore(score).then((_) {
      widget.onQuizCompleted();
    });
  }

  void _restartQuiz() {
    Navigator.pop(context);
  }

  String _formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  void initState() {
    super.initState();
    _startTime = DateTime.now();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz'),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Row(
              children: [
                const Icon(Icons.score, size: 20),
                const SizedBox(width: 5),
                Text(
                  '$_score',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Pertanyaan ${_currentQuestionIndex + 1}/${computerQuestions.length}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Chip(
                          label: Text('$_score Poin'),
                          backgroundColor: Colors.blue[50],
                          side: BorderSide.none,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: (_currentQuestionIndex + 1) / computerQuestions.length,
                      backgroundColor: Colors.grey[200],
                      color: Colors.blue,
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Pemain:'),
                        Text(
                          widget.playerName,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            if (!_quizCompleted) ...[
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Card(
                        elevation: 3,
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: Colors.blue,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: const Icon(
                                      Icons.question_mark,
                                      color: Colors.white,
                                      size: 20,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      computerQuestions[_currentQuestionIndex].questionText,
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.blue[50],
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Icons.lightbulb, size: 16, color: Colors.amber),
                                    const SizedBox(width: 8),
                                    Text(
                                      '${computerQuestions[_currentQuestionIndex].points} poin untuk jawaban benar',
                                      style: const TextStyle(fontSize: 14),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 20),
                      
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: computerQuestions[_currentQuestionIndex].options.length,
                        itemBuilder: (context, index) {
                          final question = computerQuestions[_currentQuestionIndex];
                          final bool isSelected = _userAnswers[_currentQuestionIndex] == index;
                          final bool isCorrect = index == question.correctAnswerIndex;
                          
                          Color? cardColor;
                          Color? textColor;
                          IconData? icon;
                          Color? iconColor;
                          
                          if (isSelected) {
                            if (isCorrect) {
                              cardColor = Colors.green[50];
                              textColor = Colors.green[900];
                              icon = Icons.check_circle;
                              iconColor = Colors.green;
                            } else {
                              cardColor = Colors.red[50];
                              textColor = Colors.red[900];
                              icon = Icons.cancel;
                              iconColor = Colors.red;
                            }
                          }
                          
                          return Card(
                            color: cardColor,
                            elevation: 2,
                            margin: const EdgeInsets.only(bottom: 12),
                            shape: RoundedRectangleBorder(
                              side: BorderSide(
                                color: isSelected 
                                    ? (isCorrect ? Colors.green : Colors.red)
                                    : Colors.grey[300]!,
                                width: isSelected ? 2 : 1,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: ListTile(
                              title: Text(
                                question.options[index],
                                style: TextStyle(
                                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                  color: textColor,
                                ),
                              ),
                              trailing: isSelected
                                  ? Icon(icon, color: iconColor)
                                  : const Icon(Icons.circle_outlined, color: Colors.grey),
                              onTap: () => _answerQuestion(index),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 20),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _currentQuestionIndex > 0
                              ? () => _goToQuestion(_currentQuestionIndex - 1)
                              : null,
                          icon: const Icon(Icons.arrow_back),
                          label: const Text('Sebelumnya'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey[100],
                            foregroundColor: Colors.black87,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            if (_currentQuestionIndex < computerQuestions.length - 1) {
                              _goToQuestion(_currentQuestionIndex + 1);
                            } else if (_userAnswers[_currentQuestionIndex] != null) {
                              _answerQuestion(_userAnswers[_currentQuestionIndex]!);
                            }
                          },
                          icon: const Icon(Icons.arrow_forward),
                          label: Text(
                            _currentQuestionIndex < computerQuestions.length - 1 
                                ? 'Berikutnya' 
                                : 'Selesai',
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ] else ...[
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Card(
                        elevation: 5,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(30),
                          child: Column(
                            children: [
                              Icon(
                                _score >= 70
                                    ? Icons.emoji_events
                                    : _score >= 50
                                        ? Icons.star
                                        : Icons.sentiment_dissatisfied,
                                size: 80,
                                color: _score >= 70
                                    ? Colors.amber
                                    : _score >= 50
                                        ? Colors.blue
                                        : Colors.orange,
                              ),
                              const SizedBox(height: 20),
                              
                              const Text(
                                'QUIZ SELESAI!',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blue,
                                ),
                              ),
                              const SizedBox(height: 10),
                              
                              Text(
                                widget.playerName,
                                style: const TextStyle(
                                  fontSize: 18,
                                  color: Colors.grey,
                                ),
                              ),
                              const SizedBox(height: 30),
                              
                              Container(
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color: Colors.blue[50],
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(color: Colors.blue, width: 2),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      '$_score POIN',
                                      style: const TextStyle(
                                        fontSize: 40,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.blue,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      '${(_score / 100 * 100).toStringAsFixed(0)}%',
                                      style: const TextStyle(fontSize: 24, color: Colors.grey),
                                    ),
                                  ],
                                ),
                              ),
                              
                              const SizedBox(height: 30),
                              
                              GridView.count(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                crossAxisCount: 2,
                                childAspectRatio: 2,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                                children: [
                                  StatCardWidget(
                                    title: 'Jawaban Benar',
                                    value: '$_correctAnswers/${computerQuestions.length}',
                                    icon: Icons.check_circle,
                                    color: Colors.green,
                                  ),
                                  StatCardWidget(
                                    title: 'Akurasi',
                                    value: '${(_correctAnswers / computerQuestions.length * 100).toStringAsFixed(1)}%',
                                    icon: Icons.bar_chart,
                                    color: Colors.blue,
                                  ),
                                  StatCardWidget(
                                    title: 'Poin/Jawaban',
                                    value: '10',
                                    icon: Icons.star,
                                    color: Colors.amber,
                                  ),
                                  StatCardWidget(
                                    title: 'Waktu',
                                    value: _formatTime(DateTime.now().difference(_startTime).inSeconds),
                                    icon: Icons.timer,
                                    color: Colors.purple,
                                  ),
                                ],
                              ),
                              
                              const SizedBox(height: 30),
                              
                              Text(
                                _score >= 80
                                    ? '🎉 LUAR BIASA! Pengetahuan komputer Anda sangat baik!'
                                    : _score >= 60
                                        ? '👍 BAGUS! Anda cukup memahami komponen komputer'
                                        : '💪 TETAP SEMANGAT! Perbanyak belajar tentang hardware komputer',
                                style: const TextStyle(fontSize: 16),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 20),
                      
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () => Navigator.pop(context),
                              icon: const Icon(Icons.home),
                              label: const Text('Home'),
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 15),
                                backgroundColor: Colors.grey[100],
                                foregroundColor: Colors.black87,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: _restartQuiz,
                              icon: const Icon(Icons.refresh),
                              label: const Text('Ulangi Quiz'),
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 15),
                                backgroundColor: Colors.green,
                                foregroundColor: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 20),
                      
                      const Text(
                        'REVIEW JAWABAN',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      
                      ...List.generate(computerQuestions.length, (index) {
                        final question = computerQuestions[index];
                        final int? userAnswer = _userAnswers[index];
                        final bool isCorrect = userAnswer == question.correctAnswerIndex;
                        
                        return Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          color: isCorrect ? Colors.green[50] : Colors.red[50],
                          child: ExpansionTile(
                            leading: CircleAvatar(
                              backgroundColor: isCorrect ? Colors.green : Colors.red,
                              foregroundColor: Colors.white,
                              child: Text('${index + 1}'),
                            ),
                            title: Text(
                              question.questionText,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Text(
                              isCorrect 
                                  ? '✓ Jawaban Anda Benar (+${question.points} poin)'
                                  : '✗ Jawaban Anda Salah',
                              style: TextStyle(
                                color: isCorrect ? Colors.green[800] : Colors.red[800],
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (userAnswer != null) ...[
                                      Text(
                                        'Jawaban Anda: ${question.options[userAnswer]}',
                                        style: TextStyle(
                                          color: isCorrect ? Colors.green[800] : Colors.red[800],
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                    ],
                                    Text(
                                      'Jawaban Benar: ${question.options[question.correctAnswerIndex]}',
                                      style: const TextStyle(
                                        color: Colors.blue,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: Colors.blue[50],
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'Penjelasan:',
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: Colors.blue,
                                            ),
                                          ),
                                          const SizedBox(height: 5),
                                          Text(question.explanation),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Row(
                                      children: [
                                        const Icon(Icons.score, size: 16, color: Colors.amber),
                                        const SizedBox(width: 5),
                                        Text(
                                          'Nilai: ${isCorrect ? question.points : 0}/${question.points} poin',
                                          style: const TextStyle(fontWeight: FontWeight.bold),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class StatCardWidget extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  
  const StatCardWidget({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });
  
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 5),
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              title,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}