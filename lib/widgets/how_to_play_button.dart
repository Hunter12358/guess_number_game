import 'package:flutter/material.dart';

class HowToPlayButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (context) {
            return FractionallySizedBox(
              heightFactor: 0.8, // 80% of screen height
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// drag handle (premium UI)
                    Center(
                      child: Container(
                        width: 50,
                        height: 5,
                        decoration: BoxDecoration(
                          color: Colors.grey,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    const Text(
                      "🎯 How To Play",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Expanded(
                      child: SingleChildScrollView(
                        child: Text(
                          "• The game chooses a random number based on the selected difficulty.\n\n"
                          "• Your goal is to guess the correct number before you run out of attempts.\n\n"
                          "• After each guess, you will receive a hint:\n"
                          "   - Too High → Try a smaller number\n"
                          "   - Too Low → Try a larger number\n\n"
                          "• Use your attempts wisely — fewer guesses means a higher score.\n\n"
                          "💡 Tip: Think logically and narrow down the range step by step.",
                          style: TextStyle(
                            fontSize: 18,
                            height: 1.5,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
      style: TextButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: Colors.blue,
      ),
      child: Text('How to play', style: TextStyle(fontSize: 20)),
    );
  }
}
