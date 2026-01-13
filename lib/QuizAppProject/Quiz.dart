import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'Card.dart';

enum Answer { a, b, c, d }

class clsQuiz extends StatelessWidget {
  final String Question;
  final Answer answer;
  final String OptionA;
  final String OptionB;
  final String OptionC;
  final String OptionD;
  final VoidCallback actionIfTrue;
  final VoidCallback actionIfFalse;

  const clsQuiz({
    super.key,
    required this.Question,
    required this.answer,
    required this.OptionA,
    required this.OptionB,
    required this.OptionC,
    required this.OptionD,
    required this.actionIfTrue,
    required this.actionIfFalse,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          Question,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),

        clsCard(
          title: OptionA,
          leading: Text("a"),
          subTitle: "",
          trealin: "",
          action: (answer == Answer.a) ? actionIfTrue : actionIfFalse,
        ),
        clsCard(
          title: OptionB,
          leading: Text("b"),
          subTitle: "",
          trealin: "",
          action: (answer == Answer.b) ? actionIfTrue : actionIfFalse,
        ),
        clsCard(
          title: OptionC,
          leading: Text("c"),
          subTitle: "",
          trealin: "",
          action: (answer == Answer.c) ? actionIfTrue : actionIfFalse,
        ),
        clsCard(
          title: OptionD,
          leading: Text("d"),
          subTitle: "",
          trealin: "",
          action: (answer == Answer.d) ? actionIfTrue : actionIfFalse,
        ),
      ],
    );
  }
}
