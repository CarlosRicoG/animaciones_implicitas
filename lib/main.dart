import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ColorAnimationPage(),
    );
  }
}

class ColorAnimationPage extends StatefulWidget {
  const ColorAnimationPage({super.key});

  @override
  State<ColorAnimationPage> createState() => _ColorAnimationPageState();
}

class _ColorAnimationPageState extends State<ColorAnimationPage> {
  final Random _random = Random();

  // Variables que cambiarán con el botón
  Color _color = Colors.blue;
  double _width = 100;
  double _height = 100;
  double _borderRadius = 8;

  void _changeContainer() {
    setState(() {
      // Cambiar color aleatorio
      _color = Color.fromRGBO(
        _random.nextInt(256),
        _random.nextInt(256),
        _random.nextInt(256),
        1,
      );

      // Cambiar tamaño aleatorio
      _width = 50 + _random.nextInt(200).toDouble();
      _height = 50 + _random.nextInt(200).toDouble();

      // Cambiar radio de borde (forma)
      _borderRadius = _random.nextInt(100).toDouble();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ejemplo: AnimatedContainer")),
      body: Center(
        child: AnimatedContainer(
          width: _width,
          height: _height,
          decoration: BoxDecoration(
            color: _color,
            borderRadius: BorderRadius.circular(_borderRadius),
          ),
          duration: const Duration(seconds: 2), // Tiempo de animación
          curve: Curves.easeInOut, // Efecto de la animación
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _changeContainer,
        child: const Icon(Icons.play_arrow),
      ),
    );
  }
}