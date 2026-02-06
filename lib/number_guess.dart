import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:guess_number/lose_screen.dart';
import 'package:guess_number/win_screen.dart';

class NumberGuess extends StatefulWidget {
  const NumberGuess({
    super.key,
    required this.difficultyAttempt,
    required this.numberDomain,
  });

  final int difficultyAttempt;
  final int numberDomain;

  @override
  State<NumberGuess> createState() {
    return _NumberGuessState();
  }
}

class _NumberGuessState extends State<NumberGuess> {
  var numberController = TextEditingController();
  String result = "Result Here:";
  bool? lastResult;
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
    int? userNum = int.tryParse(numberController.text.trim());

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
      return false;
    } else if (userNum < randomNum) {
      result = "Too low, try a higher number";
      return false;
    }

    return true;
  }

  @override
  void dispose() {
    super.dispose();
    numberController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (lastResult == true) {
      return WinScreen(
        score: userAnswers,
        remainingAttempts: attempts,
        maxAttempts: widget.difficultyAttempt,
      );
    }
    if (attempts == 0) {
      return LoseScreen(correctNumber: randomNum, answerHistory: userAnswers);
    }
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      appBar: AppBar(shadowColor: Colors.red,
        forceMaterialTransparency: true,
        foregroundColor: Colors.white,
        title: Text('Guess the Number',style: TextStyle(color: Colors.white,fontSize: 26),),
        centerTitle: true,
        actions: [
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Number is ${randomNum % 2 == 0 ? 'even' : 'Odd'}',
                    style: TextStyle(
                      color: const Color.fromARGB(255, 3, 202, 9),
                      fontSize: 26,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: const Color.fromARGB(255, 255, 235, 164),
            ),
            child: Text('Hint', style: TextStyle(fontSize: 22)),
          ),
        ],
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Pick a number between 0 and $domain',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 26,
              color: const Color.fromARGB(255, 255, 239, 93),
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 200),
          Text(
            '$attempts attempt(s) left',
            style: TextStyle(fontSize: 18, color: Colors.black),
          ),
          TextField(
            onEditingComplete: () {
              setState(() {
                lastResult = isCorrectNumber();
                numberController.clear();
              });
            },
            controller: numberController,
            keyboardType: TextInputType.number,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
            decoration: InputDecoration(
              hint: Text(
                'Guess the number here..',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
              hintStyle: TextStyle(color: Colors.blue.shade500),
              filled: true,
              fillColor: Colors.grey.shade200,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 18,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(28),
                borderSide: BorderSide(color: Colors.red, width: 2),
              ),
            ),
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          ),
          SizedBox(height: 20),
          if (userAnswers.isNotEmpty)
            Text(
              'You chose: ${userAnswers.last}',
              style: TextStyle(fontSize: 24),
            ),
          Text(
            result,
            style: TextStyle(
              fontSize: 24,
              color: userAnswers.isEmpty
                  ? Colors.black
                  : Color.fromARGB(255, 125, 11, 3),
            ),
          ),
          SizedBox(height: 30),
        ],
      ),
    );
  }
}
