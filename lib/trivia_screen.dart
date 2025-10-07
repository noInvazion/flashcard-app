import 'package:flashcard_app/components/answer_button.dart';
import 'package:flashcard_app/models/trivia.dart';
import 'package:flashcard_app/result_screen.dart';
import 'package:flutter/material.dart';
import 'data/trivia_questions.dart';

class TriviaScreen extends StatefulWidget {
  const TriviaScreen({super.key});

  @override
  State<TriviaScreen> createState() => _TriviaScreenState();
}

class _TriviaScreenState extends State<TriviaScreen> {
  List<Trivia> sessionQuestions = [];
  List<int> correctIndices = [];

  int index = 0;
  bool isTriviaCompleted = false;

  @override
  void initState() {
    super.initState();
    setUpQuiz();
  }

  void setUpQuiz() {
    sessionQuestions = triviaQuestions
        .map((t) => Trivia(t.question, List<String>.from(t.answers)))
        .toList();

    sessionQuestions.shuffle();

    for (var question in sessionQuestions) {
      question.answers.shuffle();
    }
  }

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

    String question = sessionQuestions[index].question;
    List answer = sessionQuestions[index].answers;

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
