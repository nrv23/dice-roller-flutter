import 'package:flutter/material.dart';

import 'package:first_app_new/gradient_container.dart';

void main() {
  runApp(
    const MaterialApp(
      home: Scaffold(
        body: GradientContainer(colors: [
          Color.fromARGB(255, 72, 17, 201),
           Color.fromARGB(255, 16, 183, 136),
        ],),
      ),
    ),
  );
}