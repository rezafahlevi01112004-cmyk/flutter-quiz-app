import 'package:flutter/material.dart';
import 'quiz_screen.dart';
import 'high_score_screen.dart';
import '../data/score_repository.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScoreRepository _scoreRepository = ScoreRepository();
  int _highestScore = 0;
  int _totalQuizzes = 0;
  String? _playerName;
  final TextEditingController _nameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadStatistics();
  }

  Future<void> _loadStatistics() async {
    final highestScore = await _scoreRepository.getHighestScore();
    final totalQuizzes = await _scoreRepository.getTotalQuizzes();
    
    setState(() {
      _highestScore = highestScore;
      _totalQuizzes = totalQuizzes;
    });
  }

  void _showNameDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Masukkan Nama Anda'),
        content: TextField(
          controller: _nameController,
          decoration: const InputDecoration(
            hintText: 'Nama pemain',
            border: OutlineInputBorder(),
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              if (_nameController.text.trim().isNotEmpty) {
                setState(() {
                  _playerName = _nameController.text.trim();
                });
                Navigator.pop(context);
                _startQuiz();
              }
            },
            child: const Text('Mulai'),
          ),
        ],
      ),
    );
  }

  void _startQuiz() {
    if (_playerName == null) {
      _showNameDialog();
      return;
    }
    
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => QuizScreen(
          playerName: _playerName!,
          onQuizCompleted: _loadStatistics,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Komputer'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const HighScoreScreen(),
                ),
              );
            },
            icon: const Icon(Icons.leaderboard),
            tooltip: 'High Scores',
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo/Icon
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.blue, width: 3),
                ),
                child: const Icon(
                  Icons.computer,
                  size: 80,
                  color: Colors.blue,
                ),
              ),
              
              const SizedBox(height: 30),
              
              // Judul
              const Text(
                'QUIZ KOMPONEN KOMPUTER',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 10),
              
              const Text(
                'Test pengetahuan Anda tentang hardware komputer',
                style: TextStyle(fontSize: 16, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 40),
              
              // Stats Card - PERBAIKAN
              Card(
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const Text(
                        'STATISTIK',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildStatItem(
                            icon: Icons.emoji_events,
                            value: '$_highestScore',
                            label: 'High Score',
                            color: Colors.amber,
                          ),
                          _buildStatItem(
                            icon: Icons.quiz,
                            value: '$_totalQuizzes',
                            label: 'Quiz Diselesaikan',
                            color: Colors.green,
                          ),
                          _buildStatItem(
                            icon: Icons.score,
                            value: '100',
                            label: 'Max Score',
                            color: Colors.purple,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 30),
              
              // Player Info
              if (_playerName != null) ...[
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.person, color: Colors.blue),
                        const SizedBox(width: 10),
                        Text(
                          'Pemain: $_playerName',
                          style: const TextStyle(fontSize: 16),
                        ),
                        IconButton(
                          onPressed: () {
                            setState(() {
                              _playerName = null;
                              _nameController.clear();
                            });
                          },
                          icon: const Icon(Icons.edit, size: 18),
                          tooltip: 'Ganti Nama',
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
              
              // Start Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _startQuiz,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.play_arrow),
                      SizedBox(width: 10),
                      Text('MULAI QUIZ'),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Rules Card - VERSI SEDERHANA
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.info, color: Colors.blue),
                          SizedBox(width: 10),
                          Text(
                            'Peraturan Quiz:',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      _buildRuleItem('10 pertanyaan tentang komponen komputer'),
                      _buildRuleItem('10 poin per jawaban benar'),
                      _buildRuleItem('Total maksimal 100 poin'),
                      _buildRuleItem('Waktu unlimited'),
                      _buildRuleItem('High score akan disimpan'),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 20),
              
              const Text(
                '© 2024 Quiz Komputer App - Dibuat dengan Flutter',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem({
    required IconData icon,
    required String value,
    required String label,
    required Color color,
  }) {
    return Column(
      children: [
        Icon(icon, color: color),
        const SizedBox(height: 5),
        Text(
          value,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(label),
      ],
    );
  }

  Widget _buildRuleItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• '),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}