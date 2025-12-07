import 'package:flutter/material.dart';

class Pantalla2 extends StatelessWidget {
  // Variable para almacenar el dato recibido
  final String datorecibido;

  // Constructor que obliga a recibir el dato
  const Pantalla2({super.key, required this.datorecibido});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pantalla 2')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Muestra el texto recibido
            Text(
              datorecibido,
              style: const TextStyle(fontSize: 20),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20), // Espacio
            // Botón para regresar
            ElevatedButton(
              child: const Text('Volver a la pantalla 1'),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
