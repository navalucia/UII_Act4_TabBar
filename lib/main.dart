import 'package:flutter/material.dart';
import 'package:myapp/pantallas/carrito.dart';
import 'package:myapp/pantallas/favoritos.dart';
import 'package:myapp/pantallas/inicio.dart';
import 'package:myapp/pantallas/menu.dart';
import 'package:myapp/pantallas/perfil.dart';

void main() => runApp(const CafeteriaApp());

class CafeteriaApp extends StatelessWidget {
  const CafeteriaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Coffee Cat',
      // Definición de la ruta inicial
      initialRoute: '/',
      // Mapa de rutas nombradas (5 pantallas + Main)
      routes: {
        '/': (context) => const MainScreen(),
        '/inicio': (context) => const InicioScreen(),
        '/menu': (context) => const MenuScreen(),
        '/carrito': (context) => const CarritoScreen(), // Ruta actualizada
        '/favoritos': (context) => const FavoritosScreen(),
        '/perfil': (context) => const PerfilScreen(),
      },
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFFF9C4), // Amarillo Pastel
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFFD1DC), // Rosita Pastel
          foregroundColor: Colors.black, // Texto e iconos negros
          elevation: 0,
        ),
      ),
    );
  }
}

// --- CONTENEDOR PRINCIPAL CON EL BOTTOM NAVIGATION BAR ---
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  // Lista de las clases de cada pantalla
  final List<Widget> _screens = [
    const InicioScreen(),
    const MenuScreen(),
    const CarritoScreen(), // Tercera posición
    const FavoritosScreen(),
    const PerfilScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Coffee Cat', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed, // Permite más de 3 items con fondo fijo
        backgroundColor: Colors.white,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black45,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.coffee_outlined), label: 'Menú'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: 'Carrito'), // Icono Carrito
          BottomNavigationBarItem(icon: Icon(Icons.favorite_outline), label: 'Favoritos'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Perfil'),
        ],
      ),
    );
  }
}






