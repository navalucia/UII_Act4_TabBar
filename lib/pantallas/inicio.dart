import 'package:flutter/material.dart';

// --- 1. PANTALLA DE INICIO (HOME) ---
class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('Bienvenidos', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Image.network('https://raw.githubusercontent.com/navalucia/imagenes_cafetria/refs/heads/main/affogato.jpg', width: 150),
          const Text('Tu café favorito en un solo lugar', style: TextStyle(color: Colors.black87)),
        ],
      ),
    );
  }
}