import 'package:flutter/material.dart';
import 'mis_paginas_tab/home_page.dart';
import 'mis_paginas_tab/colecciones_page.dart';
import 'mis_paginas_tab/buscar_page.dart';
import 'mis_paginas_tab/favoritos_page.dart';
import 'mis_paginas_tab/perfil_page.dart';
import 'mis_paginas_tab/tab_root.dart';

void main() {
  runApp(const JoyeriaBApp());
}

class JoyeriaBApp extends StatelessWidget {
  const JoyeriaBApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Joyería B',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.dark(
          primary: const Color(0xFF8B1A3A),
          secondary: const Color(0xFFB5294E),
          surface: const Color(0xFF1A0A0F),
          onPrimary: const Color(0xFFF5E6EA),
          onSecondary: const Color(0xFFF5E6EA),
          onSurface: const Color(0xFFF5E6EA),
          tertiary: const Color(0xFFD4AF7A),
        ),
        scaffoldBackgroundColor: const Color(0xFF1A0A0F),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1A0A0F),
          foregroundColor: Color(0xFFF5E6EA),
          elevation: 0,
        ),
        fontFamily: 'Georgia',
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const TabRoot(),
        '/home': (context) => const HomePage(),
        '/colecciones': (context) => const ColeccionesPage(),
        '/buscar': (context) => const BuscarPage(),
        '/favoritos': (context) => const FavoritosPage(),
        '/perfil': (context) => const PerfilPage(),
      },
    );
  }
}