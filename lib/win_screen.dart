import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class WinScreen extends StatelessWidget {
  const WinScreen({
    super.key,
    required this.score,
    required this.maxAttempts,
    required this.remainingAttempts,
    required this.isNewHighScore,
    required this.newScore,
  });
  final List<int> score;
  final int maxAttempts;
  final int remainingAttempts;
  final bool isNewHighScore;
  final int newScore;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 231, 205, 126),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isNewHighScore)
              Text(
                'New bestScore is: $newScore',
                style: TextStyle(color: Colors.black, fontSize: 22),
              ),
            SizedBox(height: 20),
            Text(
              'You Won with ${score.length} attempts',
              style: TextStyle(color: Colors.black, fontSize: 24),
            ),
            Text(
              'Your Score is: $newScore',
              style: TextStyle(
                color: const Color.fromARGB(255, 66, 8, 166),
                fontSize: 26,
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  elevation: 6,
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(
                  'Restart Game',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BestScoreProvider extends Notifier<int> {
  @override
  int build() {
    return 0;
  }

  bool setHighScore(int newScore) {
    if (newScore > state) {
      state = newScore;
      return true;
    }
    return false;
  }
}

final bestScoreProvider = NotifierProvider<BestScoreProvider, int>(
  () => BestScoreProvider(),
);
