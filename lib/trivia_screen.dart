import 'package:flutter/material.dart';

class TriviaScreen extends StatefulWidget {
  const TriviaScreen(this.activeScreen, {super.key});

  final String activeScreen;

  @override
  State<TriviaScreen> createState() => _TriviaScreenState();
}

class _TriviaScreenState extends State<TriviaScreen> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}