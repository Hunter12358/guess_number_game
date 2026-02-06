import 'package:flutter/material.dart';

class WinScreen extends StatelessWidget {
  const WinScreen({
    super.key,
    required this.score,
    required this.maxAttempts,
    required this.remainingAttempts,
  });
  final List<int> score;
  final int maxAttempts;
  final int remainingAttempts;
  @override
  Widget build(BuildContext context) {
    int winScore() {
      return ((remainingAttempts / maxAttempts) * 100).round();
    }

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 231, 205, 126),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'You Won with ${score.length} attempts',
              style: TextStyle(color: Colors.black, fontSize: 24),
            ),
            Text(
              'Your Score is: ${winScore()}',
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
                    borderRadius: BorderRadiusGeometry.circular(14),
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
