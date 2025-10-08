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
  int scoreCount = 0;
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

  @override
  Widget build(BuildContext context) {
    final String correctAnswer = sessionQuestions[index].correctAnswer;

    onAnswerClicked(String selectedAnswer) {
      setState(() {
        if (selectedAnswer == correctAnswer) {
          scoreCount++;
        }
        if (index < triviaQuestions.length - 1) {
          index++;
        } else {
          isTriviaCompleted = true;
        }
      });
    }

    String question = sessionQuestions[index].question;
    List answer = sessionQuestions[index].answers;

    if (isTriviaCompleted == true) {
      return ResultScreen(scoreCount: scoreCount);
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Question
        Text(question, style: TextStyle(fontSize: 18)),

        SizedBox(height: 30),

        // Options
        AnswerButton(
          answerText: answer[0],
          onTap: () {
            onAnswerClicked(answer[0]);
          },
        ),
        AnswerButton(
          answerText: answer[1],
          onTap: () {
            onAnswerClicked(answer[1]);
          },
        ),
        AnswerButton(
          answerText: answer[2],
          onTap: () {
            onAnswerClicked(answer[2]);
          },
        ),
        AnswerButton(
          answerText: answer[3],
          onTap: () {
            onAnswerClicked(answer[3]);
          },
        ),

        // Previous and Next Button
      ],
    );
  }
}
