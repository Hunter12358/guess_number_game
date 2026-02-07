import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:guess_number/lose_screen.dart';
import 'package:guess_number/win_screen.dart';

class NumberGuess extends ConsumerStatefulWidget {
  const NumberGuess({
    super.key,
    required this.difficultyAttempt,
    required this.numberDomain,
  });

  final int difficultyAttempt;
  final int numberDomain;

  @override
  ConsumerState<NumberGuess> createState() => _NumberGuessState();
}

class _NumberGuessState extends ConsumerState<NumberGuess> {
  final numberController = TextEditingController();
  String result = "Result Here:";
  bool? lastResult;
  bool _isNewHighScore = false; // Track if the user beat the high score
  List<int> userAnswers = [];

  late int domain;
  late int randomNum;
  late int attempts;

  @override
  void initState() {
    super.initState();
    attempts = widget.difficultyAttempt;
    domain = widget.numberDomain;
    randomNum = Random().nextInt(domain) + 1;
  }

  bool isCorrectNumber() {
    final userNum = int.tryParse(numberController.text.trim());

    if (userNum == null) {
      result = 'Please enter a valid number';
      return false;
    }

    userAnswers.add(userNum);

    if (userNum == randomNum) {
      result = "Correct";
      return true;
    }

    attempts--;

    if (userNum > randomNum) {
      result = "Too High, try a smaller number";
    } else {
      result = "Too Low, try a higher number";
    }

    return false;
  }

  @override
  void dispose() {
    numberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bestScore = ref.watch(bestScoreProvider);

    // Win case
    if (lastResult == true) {
      final denom = widget.difficultyAttempt == 0
          ? 1
          : widget.difficultyAttempt;
      final newScore = ((attempts / denom) * 100).round();

      return WinScreen(
        score: userAnswers,
        remainingAttempts: attempts,
        maxAttempts: widget.difficultyAttempt,
        isNewHighScore: _isNewHighScore,
        newScore: newScore,
      );
    }

    // Lose case
    if (attempts == 0) {
      return LoseScreen(correctNumber: randomNum, answerHistory: userAnswers);
    }

    // Main game UI
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(
        forceMaterialTransparency: true,
        foregroundColor: Colors.white,
        title: const Text(
          'Guess the Number',
          style: TextStyle(color: Colors.white, fontSize: 26),
        ),
        centerTitle: true,
        actions: [
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Number is ${randomNum % 2 == 0 ? 'even' : 'odd'}',
                    style: const TextStyle(
                      color: Color.fromARGB(255, 3, 202, 9),
                      fontSize: 26,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: const Color.fromARGB(255, 245, 225, 155),
            ),
            child: const Text('Hint', style: TextStyle(fontSize: 22)),
          ),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Best Score: $bestScore',
            style: const TextStyle(
              color: Color.fromARGB(255, 59, 27, 66),
              fontSize: 22,
            ),
          ),
          Text(
            'Pick a number between 1 and $domain',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 26,
              color: Color.fromARGB(255, 97, 2, 62),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 200),
          Text(
            '$attempts attempt(s) left',
            style: const TextStyle(fontSize: 18, color: Colors.black),
          ),
          TextField(
            onEditingComplete: () {
              final correct = isCorrectNumber();
              numberController.clear();

              if (correct) {
                final denom = widget.difficultyAttempt == 0
                    ? 1
                    : widget.difficultyAttempt;
                final newScore = ((attempts / denom) * 100).round();

                // Update the best score provider and save the result
                final isNew = ref
                    .read(bestScoreProvider.notifier)
                    .setHighScore(newScore);

                setState(() {
                  lastResult = true;
                  _isNewHighScore = isNew;
                });
              } else {
                setState(
                  () {},
                ); // refresh UI for remaining attempts and result text
              }
            },
            controller: numberController,
            keyboardType: TextInputType.number,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
            decoration: InputDecoration(
              hintText: 'Guess the number here..',
              hintStyle: TextStyle(color: Colors.blue.shade500),
              filled: true,
              fillColor: Colors.grey.shade200,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 18,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(28),
                borderSide: const BorderSide(color: Colors.red, width: 2),
              ),
            ),
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          ),
          const SizedBox(height: 20),
          if (userAnswers.isNotEmpty)
            Text(
              'You chose: ${userAnswers.last}',
              style: const TextStyle(fontSize: 24),
            ),
          Text(
            result,
            style: TextStyle(
              fontSize: 24,
              color: userAnswers.isEmpty
                  ? Colors.black
                  : const Color.fromARGB(255, 125, 11, 3),
            ),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
