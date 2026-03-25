
import 'package:flutter/material.dart';

class StyledText extends StatelessWidget {

  final String text;
  final Color color;
  final double fontSize;
  // constructor que recibe el texto a mostrar, y lo asigna a la variable text, que es final porque no se va a modificar despues de ser asignada en el constructor
  const StyledText(this.text, this.color, this.fontSize, {super.key});

  @override
  Widget build(context) {
    return Text(
      text,
      style: TextStyle(
        color: color,
        fontSize: fontSize,
      ),
    );
  }
}
