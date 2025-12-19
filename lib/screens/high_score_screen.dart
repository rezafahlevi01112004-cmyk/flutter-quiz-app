import 'package:flutter/material.dart';
import '../data/score_repository.dart';
import '../models/score_model.dart';
import 'package:intl/intl.dart';

class HighScoreScreen extends StatefulWidget {
  const HighScoreScreen({super.key});

  @override
  State<HighScoreScreen> createState() => _HighScoreScreenState();
}

class _HighScoreScreenState extends State<HighScoreScreen> {
  final ScoreRepository _scoreRepository = ScoreRepository();
  List<Score> _scores = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadScores();
  }

  Future<void> _loadScores() async {
    setState(() {
      _isLoading = true;
    });
    
    final scores = await _scoreRepository.getHighScores();
    
    setState(() {
      _scores = scores;
      _isLoading = false;
    });
  }

  Future<void> _clearScores() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus High Score'),
        content: const Text('Apakah Anda yakin ingin menghapus semua high score?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    
    if (confirmed == true) {
      await _scoreRepository.clearScores();
      _loadScores();
    }
  }

  String _formatDate(DateTime dateTime) {
    return DateFormat('dd/MM/yyyy HH:mm').format(dateTime);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('High Scores'),
        centerTitle: true,
        actions: [
          if (_scores.isNotEmpty)
            IconButton(
              onPressed: _clearScores,
              icon: const Icon(Icons.delete),
              tooltip: 'Hapus Semua',
            ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _scores.isEmpty
              ? _buildEmptyState()
              : _buildScoreList(),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.leaderboard,
            size: 80,
            color: Colors.grey,
          ),
          const SizedBox(height: 20),
          const Text(
            'Belum ada high score',
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
          const SizedBox(height: 10),
          const Text(
            'Mainkan quiz untuk membuat high score!',
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Kembali ke Home'),
          ),
        ],
      ),
    );
  }

  Widget _buildScoreList() {
    return Column(
      children: [
        // Header
        Container(
          padding: const EdgeInsets.all(16),
          color: Colors.blue[50],
          child: Row(
            children: [
              const Icon(Icons.emoji_events, color: Colors.amber),
              const SizedBox(width: 10),
              const Text(
                'TOP 10 HIGH SCORES',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              const Spacer(),
              Text(
                'Total: ${_scores.length}',
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
        
        // List Scores
        Expanded(
          child: ListView.builder(
            itemCount: _scores.length,
            itemBuilder: (context, index) {
              final score = _scores[index];
              final isFirst = index == 0;
              final isSecond = index == 1;
              final isThird = index == 2;
              
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                color: isFirst
                    ? Colors.amber[50]
                    : isSecond
                        ? Colors.blueGrey[50]
                        : isThird
                            ? Colors.orange[50]
                            : null,
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: isFirst
                        ? Colors.amber
                        : isSecond
                            ? Colors.blueGrey
                            : isThird
                                ? Colors.orange
                                : Colors.blue,
                    foregroundColor: Colors.white,
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  title: Row(
                    children: [
                      Expanded(
                        child: Text(
                          score.playerName,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${score.score}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          _buildScoreDetail(
                            Icons.check_circle,
                            '${score.correctAnswers}/${score.totalQuestions}',
                            Colors.green,
                          ),
                          const SizedBox(width: 15),
                          _buildScoreDetail(
                            Icons.bar_chart,
                            '${score.accuracy.toStringAsFixed(1)}%',
                            Colors.blue,
                          ),
                          const SizedBox(width: 15),
                          _buildScoreDetail(
                            Icons.timer,
                            '${score.timeTaken}s',
                            Colors.purple,
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _formatDate(score.dateTime),
                        style: const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        
        // Statistics Footer
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            border: Border(top: BorderSide(color: Colors.grey[300]!)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                children: [
                  const Text(
                    'HIGHEST SCORE',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  Text(
                    _scores.isNotEmpty ? _scores.first.score.toString() : '0',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
              Column(
                children: [
                  const Text(
                    'AVERAGE SCORE',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  Text(
                    _scores.isNotEmpty
                        ? (_scores.map((s) => s.score).reduce((a, b) => a + b) / _scores.length).toStringAsFixed(0)
                        : '0',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildScoreDetail(IconData icon, String text, Color color) {
    return Row(
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(fontSize: 12, color: color),
        ),
      ],
    );
  }
}