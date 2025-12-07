import 'package:flutter/material.dart';
import 'Pantalla2.dart'; // Asegúrate de importar la segunda pantalla

class Pantalla1 extends StatelessWidget {
  const Pantalla1({super.key});

  @override
  Widget build(BuildContext context) {
    // Variable con el mensaje a enviar
    const String mensaje = "Hola desde pantalla 1";

    return Scaffold(
      appBar: AppBar(title: const Text('Pantalla 1')),
      body: Center(
        child: ElevatedButton(
          child: const Text('Ir a pantalla 2'),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                // Aquí pasamos el 'mensaje' al constructor de Pantalla2
                builder: (context) => const Pantalla2(datorecibido: mensaje),
              ),
            );
          },
        ),
      ),
    );
  }
}
