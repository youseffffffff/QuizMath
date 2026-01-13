import 'package:flutter/material.dart';
import 'QuizMath.dart';

class clsQuizApp extends StatefulWidget {
  const clsQuizApp({super.key});

  @override
  State<clsQuizApp> createState() => _clsQuizAppState();
}

class _clsQuizAppState extends State<clsQuizApp> {
  Difficulty? difficulty;
  int numberOfQuestions = 15;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Quiz App"), centerTitle: true),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 20),

          const Text(
            "Choose The Difficulty",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Radio<Difficulty>(
                value: Difficulty.Easy,
                groupValue: difficulty,
                onChanged: (value) {
                  setState(() {
                    difficulty = value;
                  });
                },
              ),
              const Text("Easy"),

              Radio<Difficulty>(
                value: Difficulty.Medium,
                groupValue: difficulty,
                onChanged: (value) {
                  setState(() {
                    difficulty = value;
                  });
                },
              ),
              const Text("Medium"),

              Radio<Difficulty>(
                value: Difficulty.Hard,
                groupValue: difficulty,
                onChanged: (value) {
                  setState(() {
                    difficulty = value;
                  });
                },
              ),
              const Text("Hard"),
            ],
          ),

          const SizedBox(height: 20),

          const Text(
            "Choose The Number Of Questions",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          Slider(
            value: numberOfQuestions.toDouble(),
            min: 5,
            max: 50,
            divisions: 45,
            label: numberOfQuestions.toString(),
            onChanged: (value) {
              setState(() {
                numberOfQuestions = value.toInt();
              });
            },
          ),

          Text(
            "Selected: $numberOfQuestions Questions",
            style: const TextStyle(fontSize: 16),
          ),

          const SizedBox(height: 30),

          MaterialButton(
            color: Colors.black,
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
            child: const Text(
              "Get Start",
              style: TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            onPressed: () {
              if (difficulty == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Please select a difficulty")),
                );
                return;
              }

              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => QuizMath(
                    difficulty: difficulty!,
                    NumberOfQuestions: numberOfQuestions,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
