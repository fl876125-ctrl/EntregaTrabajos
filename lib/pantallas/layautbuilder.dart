import 'package:flutter/material.dart';

class Layoutbuilder extends StatelessWidget {
  const Layoutbuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ejemplo layoutbuilder')),
      body: Center(
        // LayoutBuilder nos da las restricciones (espacio disponible) de este widget
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Si el ancho máximo disponible es menor a 400 píxeles
            if (constraints.maxWidth < 400) {
              return Container(
                color: Colors.red,
                width: constraints.maxWidth, // Ocupa todo el ancho disponible
                height: 100,
                child: const Center(child: Text('Diseño compacto')),
              );
            } else {
              // Si el ancho es mayor o igual a 400 (ej. tablet o horizontal)
              return Container(
                color: Colors.green,
                width: constraints.maxWidth,
                height: 200,
                child: const Center(child: Text('Diseño amplio')),
              );
            }
          },
        ),
      ),
    );
  }
}
