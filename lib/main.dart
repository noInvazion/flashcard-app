import 'package:flashcard_app/trivia_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const Main());
}

class Main extends StatefulWidget {
  const Main({super.key});

  @override
  State<Main> createState() => _MainState();
}

class _MainState extends State<Main> {
  String activeScreen = "home-page";

  void Function()? loadNewScreen(String newScreen) {
    setState(() {
      activeScreen = newScreen;
    });

    

  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body:Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                    "FlashCard Trivia",
                    style: TextStyle(color: Colors.black,
                    fontSize: 24),
                  ),
          
                  SizedBox(height: 20,),
          
                  TextButton(onPressed: loadNewScreen("trivia-screen"), child: Text("Start Quiz")),
              ],
            ),
        ),
        ),
    );
  }
}
