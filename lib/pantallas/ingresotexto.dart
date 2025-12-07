import 'package:flutter/material.dart';

class IngresoTexto extends StatefulWidget {
  const IngresoTexto({super.key});

  @override
  State<IngresoTexto> createState() => IngresoTextoState();
}

class IngresoTextoState extends State<IngresoTexto> {
  final TextEditingController _controller = TextEditingController();
  final GlobalKey<FormState> llaveFormulario = GlobalKey<FormState>();
  String textoMostrado = '';

  String? opcionSeleccionada;
  final List<String> paises = [
    'Argentina',
    'España',
    'Colombia',
    'México',
    'Perú',
    'Venezuela',
    'Rep Dominicana',
  ];

  bool usuarioActivo = false;

  bool opcion1 = false;
  bool opcion2 = false;
  bool opcion3 = false;

  // NUEVO: Variable de estado para los Radio Buttons (como en 01:50)
  String? nivelExperiencia;

  void muestraTexto() {
    if (llaveFormulario.currentState!.validate()) {
      List<String> lenguajes = [];
      if (opcion1) lenguajes.add('Dart');
      if (opcion2) lenguajes.add('Java');
      if (opcion3) lenguajes.add('Python');

      final String lenguajesSeleccionados = lenguajes.isEmpty
          ? 'Ninguno'
          : lenguajes.join(', ');

      // ACTUALIZADO: Añadir el valor del radio button
      final String estadoActivo = usuarioActivo ? 'Activo' : 'Inactivo';
      final String experiencia =
          nivelExperiencia ?? 'Ninguno'; // Maneja el null

      setState(() {
        textoMostrado =
            '''texto ingresado: ${_controller.text}
País: $opcionSeleccionada
Usuario Activo: $estadoActivo
Lenguaje Seleccionado: $lenguajesSeleccionados
Nivel de Experiencia: $experiencia'''; // <-- Valor nuevo
      });
    }
  }

  void limpiaTexto() {
    setState(() {
      _controller.clear();
      textoMostrado = '';
      opcionSeleccionada = null;
      llaveFormulario.currentState!.reset();
      usuarioActivo = false;
      opcion1 = false;
      opcion2 = false;
      opcion3 = false;

      // NUEVO: Resetear el Radio Button
      nivelExperiencia = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro de nombre')),

      // ACTUALIZADO: Se reemplaza Padding/ListView por SingleChildScrollView (como en 08:30)
      body: SingleChildScrollView(
        // El padding se aplica aquí adentro
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: llaveFormulario,
          // ACTUALIZADO: El hijo ahora es un Column (como en 08:30)
          child: Column(
            // NUEVO: Alineación para que los títulos queden a la izquierda
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- TextFormField ---
              TextFormField(
                controller: _controller,
                decoration: const InputDecoration(/* ... */),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingrese algún texto';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // --- Dropdown ---
              DropdownButtonFormField<String>(
                value: opcionSeleccionada,
                decoration: const InputDecoration(/* ... */),
                items: paises.map((String valor) {
                  return DropdownMenuItem<String>(
                    value: valor,
                    child: Text(valor),
                  );
                }).toList(),
                onChanged: (nuevoValor) {
                  setState(() {
                    opcionSeleccionada = nuevoValor;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Seleccione una opcion';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // --- Switch ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Usuario activo', style: TextStyle(fontSize: 16)),
                  Switch(
                    value: usuarioActivo,
                    onChanged: (valorNuevo) {
                      setState(() {
                        usuarioActivo = valorNuevo;
                      });
                    },
                  ),
                ],
              ),

              // --- NUEVO: Radio Buttons (basado en 02:20) ---
              const SizedBox(height: 20),
              // Título para los Radio Buttons
              const Text(
                'Nivel de experiencia',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),

              // Radio Button 1: Junior (como en 03:30)
              RadioListTile<String>(
                title: const Text('Junior'),
                value: 'Junior',
                groupValue: nivelExperiencia,
                onChanged: (String? valor) {
                  setState(() {
                    nivelExperiencia = valor;
                  });
                },
              ),

              // Radio Button 2: Senior (como en 05:25)
              RadioListTile<String>(
                title: const Text('Senior'),
                value: 'Senior',
                groupValue: nivelExperiencia,
                onChanged: (String? valor) {
                  setState(() {
                    nivelExperiencia = valor;
                  });
                },
              ),
              // --- FIN DE LO NUEVO ---

              // --- Checkboxes ---
              const SizedBox(height: 20),
              const Text(
                'Seleccione lenguaje',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              CheckboxListTile(
                title: const Text('Dart'),
                value: opcion1,
                onChanged: (bool? valorNuevo) {
                  /* ... */
                },
              ),
              CheckboxListTile(
                title: const Text('Java'),
                value: opcion2,
                onChanged: (bool? valorNuevo) {
                  /* ... */
                },
              ),
              CheckboxListTile(
                title: const Text('Python'),
                value: opcion3,
                onChanged: (bool? valorNuevo) {
                  /* ... */
                },
              ),
              CheckboxListTile(
                title: const Text('C++'),
                value: opcion2,
                onChanged: (bool? valorNuevo) {
                  /* ... */
                },
              ),
              CheckboxListTile(
                title: const Text('C#'),
                value: opcion2,
                onChanged: (bool? valorNuevo) {
                  /* ... */
                },
              ),
              CheckboxListTile(
                title: const Text('C#'),
                value: opcion2,
                onChanged: (bool? valorNuevo) {
                  /* ... */
                },
              ),

              // --- Fin Checkboxes ---
              const SizedBox(height: 30),

              // --- Botones ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: muestraTexto,
                    style: ElevatedButton.styleFrom(/* ... */),
                    child: const Text('Mostrar'),
                  ),
                  ElevatedButton(
                    onPressed: limpiaTexto,
                    style: ElevatedButton.styleFrom(/* ... */),
                    child: const Text('Limpiar'),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // --- Texto de Resultado ---
              Text(
                textoMostrado.isEmpty
                    ? '''Mostrar: muestra texto
Limpiar: limpia el texto y selección'''
                    : textoMostrado,
                style: const TextStyle(fontSize: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
