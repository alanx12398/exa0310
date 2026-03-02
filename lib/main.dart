import 'package:flutter/material.dart';
import 'package:myapp/mispantallas/inicio.dart';
import 'package:myapp/mispantallas/pantalla2.dart';
import 'package:myapp/mispantallas/pantalla3.dart';

void main() {
  runApp(const RuletaApp());
}

class RuletaApp extends StatelessWidget {
  const RuletaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ruleta de Decisiones',
      initialRoute: '/',
      // Navegación por rutas nombradas exclusivamente
      routes: {
        '/': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(),
        '/roulette': (context) => const RouletteScreen(),
      },
    );
  }
}
