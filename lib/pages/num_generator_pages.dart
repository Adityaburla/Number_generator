import 'dart:math';

import 'package:material_ui/material_ui.dart';

import 'package:number_generator/widgets/buttons.dart';

class NumberGenerator extends StatefulWidget {
  const NumberGenerator({super.key});

  @override
  State<NumberGenerator> createState() => _NumberGeneratorState();
}

class _NumberGeneratorState extends State<NumberGenerator> {
  int userNumber = 0;
  int randomNumber = 0;
  int correct = 0;
  int incorrect = 0;
  int games = 0;

  final controller = TextEditingController();
  final random = Random();

  bool gameOver = false;

  void generateNumber() {
    if (controller.text.isEmpty || gameOver) return;

    int? number = int.tryParse(controller.text);

    if (number == null || number < 1 || number > 100) return;

    setState(() {
      userNumber = number;
      randomNumber = random.nextInt(100) + 1;

      if (userNumber == randomNumber) {
        correct++;
      } else {
        incorrect++;
      }

      games++;

      if (games == 10) {
        gameOver = true;
      }
      controller.clear();
    });
  }

  void resetGame() {
    setState(() {
      userNumber = 0;
      randomNumber = 0;
      correct = 0;
      incorrect = 0;
      games = 0;
      gameOver = false;
      controller.clear();
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Number Generator',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(color: Color(0xFFBDBDBD)),
        child: SafeArea(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 25),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        height: 90,
                        width: 150,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.9),
                          border: Border.all(
                            color: const Color(0xFF00796B),
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '$userNumber',
                          style: const TextStyle(fontSize: 35),
                        ),
                      ),
                      Container(
                        height: 90,
                        width: 150,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.9),
                          border: Border.all(
                            color: const Color(0xFF00796B),
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '$randomNumber',
                          style: const TextStyle(fontSize: 35),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),
                  Text('Game: $games /10'),
                  const SizedBox(height: 25),
                  TextField(
                    controller: controller,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white.withValues(alpha: 0.9),
                      hintText: 'Enter number from 1 to 100',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Color(0xFF00796B)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  gameButton(
                    'Generate Number',
                    gameOver ? () {} : generateNumber,
                  ),
                  const SizedBox(height: 20),
                  Text('Correct: $correct'),
                  const SizedBox(height: 4),
                  Text('Incorrect: $incorrect'),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.9),
                      border: Border.all(
                        color: const Color(0xFF00796B),
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'Result',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (gameOver)
                    Text(
                      correct > incorrect ? 'You Win!' : 'You Lose!',
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  if (gameOver) const SizedBox(height: 12),
                  if (gameOver) gameButton('Play Again', resetGame),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
