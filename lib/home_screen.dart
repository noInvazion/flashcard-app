import 'package:flashcard_app/trivia_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String activeScreen = "home-screen";

  switchScreen() {
    setState(() {
      activeScreen = "trivia-screen";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: activeScreen == "home-screen"
            ? Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Icon + App name
                  Icon(Icons.note_rounded, size: 180),

                  Text(
                    "FlashCard App",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 20),

                  // Start Quiz Button
                  ElevatedButton(
                    onPressed: switchScreen,
                    child: Text("Start Quiz"),
                  ),
                ],
              )
            : TriviaScreen(),
      ),
    );
  }
}
