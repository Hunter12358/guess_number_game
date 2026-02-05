import 'package:flutter/material.dart';

class WinScreen extends StatelessWidget {
  const WinScreen({
    super.key,
    required this.score,
    required this.remainingAttempts,
  });
  final List<int> score;
  final int remainingAttempts;
  @override
  Widget build(BuildContext context) {
    int winScore() {
      if (score.length == 5) {
        return 20;
      } else if (score.length == 4) {
        return 40;
      } else if (score.length == 3) {
        return 60;
      } else if (score.length == 2) {
        return 80;
      }
      return 100;
    }

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 231, 205, 126),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'You Won with ${5 - remainingAttempts} attempts',
              style: TextStyle(color: Colors.black, fontSize: 24),
            ),
            Text(
              'Your Score is: ${winScore()}',
              style: TextStyle(
                color: const Color.fromARGB(255, 66, 8, 166),
                fontSize: 26,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
