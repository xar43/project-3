import 'package:flutter/material.dart';

class AnswerButton extends StatelessWidget {
  const AnswerButton({
    super.key,
    required this.answerText,
    required this.onTap,
  });
  final String answerText;
  final void Function() onTap;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        
        padding:const EdgeInsets.symmetric(vertical: 10 , horizontal: 40,),
backgroundColor: const Color.fromARGB(255, 2, 32, 84),
foregroundColor: Colors.white,

  shape: RoundedRectangleBorder(borderRadius:BorderRadius.circular(40),side:BorderSide(style: BorderStyle.solid)),
  
        ),
    child: Text(answerText, textAlign:TextAlign.center ,),// bhai isse jo text hai na aign ho jayega jjisse jo text hai vo shi dekhega (textAlign:TextAlign.center).
    
     
    );
  }
}
