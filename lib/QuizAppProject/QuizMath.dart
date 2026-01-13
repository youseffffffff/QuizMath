import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'Quiz.dart';
import 'dart:math';

int getRandom(int min, int max) {
  return min + Random().nextInt(max - min + 1);
}

enum Difficulty { Easy, Medium, Hard }

class QuizMath extends StatefulWidget {
  final Difficulty difficulty;
  final int NumberOfQuestions;

  QuizMath({
    super.key,
    required this.difficulty,
    required this.NumberOfQuestions,
  });

  @override
  State<QuizMath> createState() => _QuizMathState(
    difficulty: this.difficulty,
    NumberOfQuestions: this.NumberOfQuestions,
  );
}

class config {
  late int OptionA;
  late int OptionB;
  late int OptionC;
  late int OptionD;
  late int N1;
  late int N2;
  late int CurrectAnswer;
  late Answer OrderOfCurrectAnswer;

  config(Difficulty difficulty) {
    switch (difficulty) {
      case Difficulty.Easy:
        N1 = getRandom(1, 10);
        N2 = getRandom(1, 10);

        break;

      case Difficulty.Medium:
        N1 = getRandom(10, 20);
        N2 = getRandom(10, 20);

        break;

      case Difficulty.Hard:
        N1 = getRandom(20, 30);
        N2 = getRandom(20, 30);

        break;
    }

    CurrectAnswer = N1 * N2;

    int OrderAns = getRandom(1, 4);

    if (OrderAns == 1) {
      OptionA = CurrectAnswer;
      OrderOfCurrectAnswer = Answer.a;

      OptionB = CurrectAnswer -= 2;
      OptionC = CurrectAnswer += 3;
      OptionD = CurrectAnswer -= 4;
    }
    if (OrderAns == 2) {
      OptionB = CurrectAnswer;
      OrderOfCurrectAnswer = Answer.b;

      OptionA = CurrectAnswer += 1;
      OptionC = CurrectAnswer -= 3;
      OptionD = CurrectAnswer += 4;
    }
    if (OrderAns == 3) {
      OptionC = CurrectAnswer;
      OrderOfCurrectAnswer = Answer.c;

      OptionA = CurrectAnswer -= 1;
      OptionB = CurrectAnswer += 2;
      OptionD = CurrectAnswer += 4;
    }
    if (OrderAns == 4) {
      OptionD = CurrectAnswer;
      OrderOfCurrectAnswer = Answer.d;

      OptionA = CurrectAnswer += 1;
      OptionB = CurrectAnswer -= 2;
      OptionC = CurrectAnswer -= 3;
    }
  }
}

class _QuizMathState extends State<QuizMath> {
  Difficulty? difficulty;
  int? NumberOfQuestions;
  late int CurrentRound;
  late int Result;
  late Text MessageUnderQuiz;
  config conf = config(Difficulty.Easy);

  _QuizMathState({required this.difficulty, required this.NumberOfQuestions}) {
    Result = 0;
    CurrentRound = 0;
    MessageUnderQuiz = Text("");
    conf = config(difficulty!);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Scaffold(
        appBar: AppBar(title: Text("Quiz Math"), centerTitle: true),

        body: Column(
          children: [
            Container(
              child: clsQuiz(
                Question:
                    "$CurrentRound / $NumberOfQuestions:  What is ${conf.N1} * ${conf.N2}?",
                answer: conf.OrderOfCurrectAnswer,
                OptionA: conf.OptionA.toString(),
                OptionB: conf.OptionB.toString(),
                OptionC: conf.OptionC.toString(),
                OptionD: conf.OptionD.toString(),
                actionIfFalse: () {
                  setState(() {
                    MessageUnderQuiz = Text(
                      "False, The Answer Is: ${conf.N1 * conf.N2}",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    );

                    if (CurrentRound == NumberOfQuestions) {
                      showDialog(
                        barrierDismissible: false,
                        context: context,
                        builder: (context) {


                          return AlertDialog(
                            title: Text("Quiz Over"),
                            content: Text("You Got $Result/$NumberOfQuestions, You Want To Play Again ?"),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  setState(() {
                                    CurrentRound = 0;
                                    Result = 0;

                                    conf = config(difficulty!);
                                    Navigator.of(context).pop();
                                  });



                                },
                                child: Text(
                                  "Yes",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                  Navigator.of(context).pop();
                                },
                                child: Text(
                                  "No",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      );

                      MessageUnderQuiz = Text("");
                    }
                    else {
                      CurrentRound++;
                      conf = config(difficulty!);
                    }
                  });
                },
                actionIfTrue: () {
                  setState(() {

                    Result++;

                    MessageUnderQuiz = Text(
                      "True",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    );

                    if (CurrentRound == NumberOfQuestions) {
                      showDialog(
                        barrierDismissible: false,
                        context: context,
                        builder: (context) {


                          return AlertDialog(
                            title: Text("Quiz Over"),
                            content: Text("You Got $Result/$NumberOfQuestions, You Want To Play Again ?"),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  setState(() {
                                    CurrentRound = 0;
                                    Result = 0;

                                    conf = config(difficulty!);
                                    Navigator.of(context).pop();
                                  });



                                },
                                child: Text(
                                  "Yes",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                  Navigator.of(context).pop();
                                },
                                child: Text(
                                  "No",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      );

                      MessageUnderQuiz = Text("");
                    }
                    else {

                      CurrentRound++;
                      conf = config(difficulty!);
                    }
                  });
                },
              ),
            ),
            MessageUnderQuiz,
          ],
        ),
      ),
    );
  }
}
