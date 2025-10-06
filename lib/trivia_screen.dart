import 'package:flashcard_app/components/answer_button.dart';
import 'package:flashcard_app/result_screen.dart';
import 'package:flutter/material.dart';
import 'data/trivia_questions.dart';

class TriviaScreen extends StatefulWidget {
  const TriviaScreen({super.key});

  @override
  State<TriviaScreen> createState() => _TriviaScreenState();
}

class _TriviaScreenState extends State<TriviaScreen> {
  int index = 0;

  bool isTriviaCompleted = false;

  void onAnswerClicked() {
    setState(() {
      if (index < triviaQuestions.length - 1) {
        index++;
      } else {
        isTriviaCompleted = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isTriviaCompleted == true) {
      return ResultScreen();
    }

    String question = triviaQuestions[index].question;
    List answer = triviaQuestions[index].answers;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Question
        Text(question, style: TextStyle(fontSize: 18)),

        SizedBox(height: 30),

        // Options
        AnswerButton(answerText: answer[0], onTap: onAnswerClicked),
        AnswerButton(answerText: answer[1], onTap: onAnswerClicked),
        AnswerButton(answerText: answer[2], onTap: onAnswerClicked),
        AnswerButton(answerText: answer[3], onTap: onAnswerClicked),

        // Previous and Next Button
      ],
    );
  }
}
