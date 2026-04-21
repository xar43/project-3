import 'package:flutter/material.dart';
import 'package:second_appli/answer_button.dart';
import 'package:second_appli/data/questions.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key, required this.onSelectAnswer});
  final void Function(String answer)
  onSelectAnswer; // this connected to quize.dart for switching the quesstion one clicking so here the function

  @override
  State<StatefulWidget> createState() {
    return _QuestionScreenState();
  }
}

class _QuestionScreenState extends State<QuestionsScreen> {
  var currentQuestionIndex = 0;

  void answerQuestion(String selectedAnswer) {
    widget.onSelectAnswer(selectedAnswer);
    //currentQuestionIndex++;
    // currentQuestionIndex += 1;
    // currentQuestionIndex = currentQuestionIndex + 1;
    setState(() {
      currentQuestionIndex++;
    });
  }

  @override
  Widget build(context) {
    final currentQuestion = questions[currentQuestionIndex];
    
    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(50),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment:
              CrossAxisAlignment.stretch, // to centered the content
          children: [
            Text(
              currentQuestion.text,
              style: GoogleFonts.dmSerifDisplay(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            ...currentQuestion. shuffledAnswers.map((answer) {
              return AnswerButton(
                answerText: answer,
                onTap: () {
                  answerQuestion(answer);
                },
              ); //--2
            }),
            // ElevatedButton(onPressed: (){},style:ElevatedButton.styleFrom(),
            //  child:const Text('Answer 1'),),
            // ElevatedButton(onPressed: (){}, child:const Text('Answer 2'),),
            // ElevatedButton(onPressed: (){}, child:const Text('Answer 3'),),
            // AnswerButton(answerText: currentQuestion.answer[0], onTap: () {}),
            // AnswerButton(answerText: currentQuestion.answer[1], onTap: () {}),
            // AnswerButton(answerText: currentQuestion.answer[2], onTap: () {}),
            // AnswerButton(answerText: currentQuestion.answer[3], onTap: () {}),// number 2 can be write in the place of this.
          ],
        ),
      ),
    );
  }
}
