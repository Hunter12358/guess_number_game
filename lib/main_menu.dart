import 'package:flutter/material.dart';
import 'package:guess_number/number_guess.dart';
import 'package:guess_number/widgets/how_to_play_button.dart';

class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 193, 182, 182),
      appBar: AppBar(
        forceMaterialTransparency: true,
        actions: [HowToPlayButton()],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Pick Your Difficulty',
              style: TextStyle(
                fontSize: 32,
                color: const Color.fromARGB(255, 47, 9, 113),
              ),
            ),
            SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.green,
                  padding: EdgeInsets.symmetric(vertical: 20),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (ctx) =>
                          NumberGuess(difficultyAttempt: 7, numberDomain: 50),
                    ),
                  );
                },
                child: Text('Easy', style: TextStyle(fontSize: 26)),
              ),
            ),
            SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.orange,
                  padding: EdgeInsets.symmetric(vertical: 20),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (ctx) =>
                          NumberGuess(difficultyAttempt: 6, numberDomain: 75),
                    ),
                  );
                },
                child: Text('Medium', style: TextStyle(fontSize: 26)),
              ),
            ),
            SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.red,
                  padding: EdgeInsets.symmetric(vertical: 20),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (ctx) =>
                          NumberGuess(difficultyAttempt: 5, numberDomain: 100),
                    ),
                  );
                },
                child: Text('Hard', style: TextStyle(fontSize: 26)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
