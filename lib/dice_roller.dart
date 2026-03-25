import 'dart:math';
import 'package:flutter/material.dart';

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});

  @override
  State<DiceRoller> createState() { // metodo que se debe implementar para crear el estado del widget, que es donde se va a guardar el valor de la imagen del dado, y se va a actualizar cada vez que se presione el boton para lanzar el dado
    return _DiceRollerState();
  }

}

class _DiceRollerState extends State<DiceRoller> { // clase que representa el estado del widget, donde se va a guardar el valor de la imagen del dado, y se va a actualizar cada vez que se presione el boton para lanzar el dado

  var diceImagePath = 'assets/images/dice-images/dice-1.png';
  final _random = Random();

  int randomDiceNumber() {
    return _random.nextInt(6) + 1; // numero aleatorio entre 1 y 6
  }

  void rollDice() {
    setState(() {
      diceImagePath = 'assets/images/dice-images/dice-${randomDiceNumber()}.png';
    });
  }
  @override
  Widget build(BuildContext context) {
    return Column( // mostrar widgets en columna
      mainAxisSize: MainAxisSize.min, // para que la columna ocupe solo el| espacio necesario para mostrar sus hijos, en vez de ocupar todo el espacio disponible
      children: [
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 350),
          transitionBuilder: (child, animation) {
            // fade + ligero scale para suavizar el cambio de dado
            return FadeTransition(
              opacity: animation,
              child: ScaleTransition(scale: animation, child: child),
            );
          },
          child: Image.asset(
            diceImagePath,
            key: ValueKey(diceImagePath), // clave única para que AnimatedSwitcher detecte el cambio
            width: 150,
          ),
        ),
        const SizedBox(height: 20),
        TextButton(
          onPressed: rollDice,
          style: TextButton.styleFrom( // darle estilo al boton
          //  padding: const EdgeInsets.only(top: 20), // agregar espacio entre la imagen y el boton
            foregroundColor: Colors.white,
            textStyle: const TextStyle(fontSize: 28),
          ), child: const Text("Roll Dice!"),
          ),
      ],
    );
  }
}