import 'package:flutter/material.dart';

class ListaElementos extends StatelessWidget {
  const ListaElementos({super.key});

  @override
  Widget build(BuildContext context) {
    // Definimos la lista de datos dentro del build
    final List<String> frutas = [
      'Manzana', 'Banana', 'Naranja', 'Uva', 'Sandía',
      'Mango', 'Fresa', 'Melón', 'Guayaba', 'Piña', 'Cereza',
      // Duplicamos para que la lista sea larga y se pueda hacer scroll
      'Manzana', 'Banana', 'Naranja', 'Uva', 'Sandía',
      'Mango', 'Fresa', 'Melón', 'Guayaba', 'Piña', 'Cereza',
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Material App',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Lista de frutas'),
          backgroundColor: Colors.teal, // Color verde azulado del video
          foregroundColor: Colors.white, // Texto blanco
        ),
        // Usamos ListView.builder para listas eficientes
        body: ListView.builder(
          itemCount: frutas.length, // Cantidad total de elementos
          itemBuilder: (context, index) {
            // Construimos cada fila de la lista
            return ListTile(
              // Ícono a la izquierda (carrito)
              leading: const Icon(Icons.local_grocery_store),

              // Título con el número de índice (+1 para que empiece en 1)
              title: Text('Fruta numero ${index + 1}'),

              // Ícono a la derecha (flecha estilo iOS)
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),

              // Acción al tocar el elemento
              onTap: () {
                // Muestra el SnackBar abajo
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Seleccionaste: ${frutas[index]}'),
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
