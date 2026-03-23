import 'package:flutter/material.dart';


// --- 5. PANTALLA DE PERFIL (PROFILE) ---
class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('Mi Cuenta', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Image.network('https://raw.githubusercontent.com/navalucia/imagenes_cafetria/refs/heads/main/descarga%20(1).jpg', width: 150),
          const Text('Configuración del perfil', style: TextStyle(color: Colors.black87)),
        ],
      ),
    );
  }
}