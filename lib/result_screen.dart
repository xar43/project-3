import 'package:flutter/material.dart';
import 'package:second_appli/data/questions.dart';
import 'package:second_appli/question_summary.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key, required this.chosenAnswer});
  final List<String> chosenAnswer;
  List<Map<String, Object>> get summaryData {
    final List<Map<String, Object>> summary = [];
    for (var i = 0; i < chosenAnswer.length; i++) {
      summary.add({
        'question_index': i,
        'question': questions[i].text,
        'correct_answer': questions[i].answers[0],
        'user_answer': chosenAnswer[i],
      });
    }
    return summary;
  }

  @override
 
  Widget build(BuildContext context) {
    
    final numTotalQuestions = questions.length;
    final numCorrectQuestions = summaryData.where(
      (data)=>  data['user_answer'] == data['correct_answer']
    ).length;
    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(50),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('you answered $numCorrectQuestions out of $numTotalQuestions question correctly!'),
            const SizedBox(height: 30),
            QuestionsSummary(summaryData),
            const SizedBox(height: 30),
            TextButton(onPressed: () {}, child: Text('restart quize!')),
          ],
        ),
      ),
    );
  }
}
