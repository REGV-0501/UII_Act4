import 'package:flutter/material.dart';

class ColeccionesPage extends StatelessWidget {
  const ColeccionesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Colecciones'),
      ),
      body: Center(
        child: Image.network(
          'https://raw.githubusercontent.com/REGV-0501/imagenes-para-flutter-6J-11-02-2026/refs/heads/main/esmeralda.png',
          width: 300,
          height: 300,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}