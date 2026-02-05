import 'package:flutter/material.dart';
import 'package:guess_number/number_guess.dart';

class LoseScreen extends StatelessWidget {
  const LoseScreen({
    super.key,
    required this.correctNumber,
    required this.answerHistory,
  });
  final int correctNumber;
  final List<int> answerHistory;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 7, 84, 146),
      body: Column(
        children: [
          SizedBox(height: 200),

          SizedBox(
            width: double.infinity,
            child: Text(
              'You Lost!!',
              style: TextStyle(color: const Color.fromARGB(255, 249, 69, 56), fontSize: 36),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 20),
          Text(
            'Your Guesses were: ',
            style: TextStyle(fontSize: 26, color: Colors.white),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (final num in answerHistory)
                Text(
                  '$num    ',
                  style: TextStyle(
                    color: const Color.fromARGB(255, 233, 121, 16),
                    fontSize: 24,
                  ),
                ),
            ],
          ),
          Text(
            'The correct number was $correctNumber',
            style: TextStyle(
              fontSize: 30,
              color: const Color.fromARGB(255, 232, 227, 227),
            ),
          ),
          SizedBox(height: 60),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (ctx) => NumberGuess()));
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
    );
  }
}
