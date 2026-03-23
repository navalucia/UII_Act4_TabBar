import 'package:flutter/material.dart';

// --- 3. PANTALLA DE CARRITO (CART) ---
class CarritoScreen extends StatelessWidget {
  const CarritoScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('Mi Carrito', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          // Imagen temática desde GitHub
          Image.network('https://raw.githubusercontent.com/navalucia/imagenes_cafetria/refs/heads/main/reposteria.jpg', width: 150),
          const Text('Tienes 0 productos seleccionados', style: TextStyle(color: Colors.black87)),
        ],
      ),
    );
  }
}