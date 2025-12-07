import 'package:flutter/material.dart';

class MyCard extends StatelessWidget {
  const MyCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Uso de Widget Card')),
      // Padding exterior (separación de la tarjeta con la pantalla)
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Card(
          elevation: 5, // Sombra
          // Borde redondeado de 15 píxeles
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(15)),
          ),
          // Padding interior (separación del texto con el borde de la tarjeta)
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              // mainAxisSize: min hace que la tarjeta se ajuste al tamaño del texto
              mainAxisSize: MainAxisSize.min,
              // Alinea los textos a la izquierda
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Aviso importante',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8), // Separación entre los textos
                Text('Tienes actualizaciones pendientes en tu aplicación'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
