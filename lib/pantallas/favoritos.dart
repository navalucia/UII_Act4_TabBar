import 'package:flutter/material.dart';

// --- 4. PANTALLA DE FAVORITOS (FAVORITES) ---
class FavoritosScreen extends StatelessWidget {
  const FavoritosScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('Mis Favoritos', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Image.network('https://raw.githubusercontent.com/navalucia/imagenes_cafetria/refs/heads/main/bebidas_calientes.jpg', width: 150),
          const Text('Lo que más te gusta', style: TextStyle(color: Colors.black87)),
        ],
      ),
    );
  }
}
