import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget {
  const StartScreen(this.startQuiz, {super.key});

  final void Function() startQuiz;

  @override
  Widget build(context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            'assets/images/quize logo.png',
            width: 300,
            color: const Color.fromARGB(152, 1, 0, 7),
          ),
          // Opacity(
          //     opacity: 0.5,
          //     child: Image.asset(
          //       'assets/images/quize logo.png',
          //     width: 300,),
          //   ),
          SizedBox(height: 80),
          const Text(
            'welcome to the XARN quiz!',
            style: TextStyle(
              color: Color.fromARGB(255, 192, 183, 183),
              fontSize: 24,
            ),
          ),

          const SizedBox(height: 30),
          OutlinedButton.icon(
            onPressed: startQuiz,
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color.fromARGB(255, 249, 246, 246),
            ),
            icon: Icon(
              Icons.arrow_right_alt,
            ), //it can be added in column but if we want to make it clickable then we place inside the outlinedbutton.icon
            label: const Text('start quize'),
          ),
        ],
      ),
    );
  }
}
