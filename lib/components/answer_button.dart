import 'package:flutter/material.dart';

class AnswerButton extends StatelessWidget {
  const AnswerButton({
    super.key,
    required this.answerText,
    required this.onTap,
  });

  final String answerText;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 350,
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor: const Color.fromARGB(255, 192, 195, 197),
          padding: EdgeInsets.symmetric(horizontal: 10),
        ),
        onPressed: onTap,
        child: Text(answerText, style: TextStyle(color: Colors.black)),
      ),
    );
  }
}
