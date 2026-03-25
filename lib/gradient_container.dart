import 'package:flutter/material.dart';
import 'package:first_app_new/dice_roller.dart';

//import 'package:first_app_new/styled_text.dart';

// generacion de variables
// recordar que, si en un widget se usan variables donde el compilador no sabe el valor antes de la ejecucion, el widget no puede ser const, 
//y por lo tanto no se puede usar en un widget const.

const startAlignment = Alignment.topLeft; // si lo que se ejecuta fuera un metodo para obtener el valor de la variable, entonces se usa final en vez de const
const endAlignment = Alignment.bottomRight;

//const String text = 'Hello World!';
//var text = 'Hello World!';

const text = 'Hello World!1';

class GradientContainer extends StatelessWidget {
 
  final List<Color> colors;
  //const GradientContainer({super.key, this.colors = const [Color.fromARGB(255, 26, 2, 80), Color.fromARGB(255, 45, 7, 98)]}); // valor por defecto para colores
  const GradientContainer({super.key, required this.colors}); // marcar como requerido el parametro de colores, para que el compilador sepa que se le va a asignar un valor antes de la ejecucion, y asi poder usar const en el constructor


  @override
  Widget build(context) {
    return Container(
      decoration:  BoxDecoration(
        gradient: LinearGradient(
          colors: colors, // este si puede ser const porque el valor de los colores se conoce antes de la ejecucion
          begin: startAlignment,
          end: endAlignment,
        ),
      ),
      child: Center( // este tambien usa const porque el compilador ya sabe antes de la ejecucion que el hijo del Center es un StyledText, aunque el valor del texto no se conozca antes de la ejecucion
        //child: StyledText(text, Colors.white, 28),
        // cargar imagenes
        child: DiceRoller()
      ),
    );
  }
}