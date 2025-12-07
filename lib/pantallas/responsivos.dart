import 'package:flutter/material.dart';

class Responsivos extends StatelessWidget {
  const Responsivos({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Material App',
      home: Scaffold(
        appBar: AppBar(title: const Text('Ejemplo Widget expanded')),
        body: Row(
          children: [
            // PRIMER ELEMENTO (Flex 1 por defecto)
            Expanded(
              child: Container(
                color: Colors.orange,
                height: 100,
                child: const Center(
                  child: Text(
                    'Home',
                    style: TextStyle(
                      fontFamily: 'Verdana',
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),

            // SEGUNDO ELEMENTO (Flex 2 - Ocupa el doble)
            Expanded(
              flex: 2, // <--- Esta propiedad hace que ocupe el doble de espacio
              child: Container(
                color: Colors.green,
                height: 100, // La altura es fija, el ancho es responsivo
                child: const Center(
                  child: Text(
                    'Menu Principal',
                    style: TextStyle(
                      fontFamily: 'Verdana',
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),

            // TERCER ELEMENTO (Flex 1 por defecto)
            Expanded(
              child: Container(
                color: Colors.blue,
                height: 100,
                child: const Center(
                  child: Text(
                    'Contacto',
                    style: TextStyle(
                      fontFamily: 'Verdana',
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
