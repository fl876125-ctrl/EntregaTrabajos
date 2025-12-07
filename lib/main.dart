import 'package:flutter/material.dart';
import 'pantallas/Scrolls.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ClassScroll(), // Cambiado de MyCard() a ClassScroll()
    );
  }
}
