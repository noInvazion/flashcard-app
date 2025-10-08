import 'package:flashcard_app/data/trivia_questions.dart';
import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.scoreCount});

  final int scoreCount;
  

  @override
  Widget build(BuildContext context) {
    int totalQuestions = triviaQuestions.length;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "Result Page!",
          style: TextStyle(
            fontSize: 24
          ),
        ),

        SizedBox(height: 25,),

        Text("You answer $scoreCount correctly out of $totalQuestions questions"),
      ],
    );
  }
}