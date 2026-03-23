import 'package:flutter/material.dart';

// --- 2. PANTALLA DE MENÚ (MENU) ---
class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('Menú Pastel', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Image.network('https://raw.githubusercontent.com/navalucia/imagenes_cafetria/refs/heads/main/bebidas_frias.jpg', width: 150),
          const Text('Explora nuestras bebidas', style: TextStyle(color: Colors.black87)),
        ],
      ),
    );
  }
}
