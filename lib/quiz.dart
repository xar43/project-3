import 'package:flutter/material.dart';
import 'package:second_appli/data/questions.dart';
import 'package:second_appli/questions_screen.dart';
import 'package:second_appli/start_screen.dart';
import 'package:second_appli/result_screen.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});
  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  List<String> _selectedAnswers = [];
  var activeScreen = "start-screen";
  // Widget? activeScreen;

  // @override
  // void initState() {
  //   activeScreen = StartScreen(switchScreen);
  //   super.initState();

  void switchScreen() {
    setState(() {
      _selectedAnswers =
          []; // ye ishliye  use kiya hai jb hm last answer pr click krte hai to ushke baad starting window kulti hai to baar baar khule ek bhi brr error na aye ishliye bs
      activeScreen = 'questions-screen';
    });
  }

  void chosenAnswer(String answer) {
    _selectedAnswers.add(answer);

    if (_selectedAnswers.length == questions.length) {
      setState(() {
        activeScreen = 'results-screen';
      });
    }
  }

  @override
  Widget build(context) {
    Widget screenWidget = StartScreen(switchScreen);

    if (activeScreen == 'questions-screen') {
      screenWidget = QuestionsScreen(onSelectAnswer: chosenAnswer);
    }
    //     ? StartScreen(switchScreen)
    //     : const QuestionsScreen();

    if (activeScreen == 'results-screen') {
      screenWidget = ResultsScreen(chosenAnswer: _selectedAnswers);
    }
    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 40, 12, 115),
                Color.fromARGB(255, 7, 90, 104),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: screenWidget,
        ),
      ),
    );
  }
}
