import 'package:flutter/material.dart';
import 'views/splash_screen.dart';
import 'views/home_screen.dart';
import 'views/problema_49_screen.dart';
import 'views/412_view.dart';
import 'views/1_view.dart';
import 'views/410_view.dart';
import 'views/413_view.dart';

void main() {
  runApp(const MyApp());
}

// Paleta de colores global de la aplicación
class AppColors {
  static const Color primary = Color(0xFF1A237E);
  static const Color accent = Color(0xFF42A5F5);
  static const Color background = Color(0xFFF5F5F5);
  static const Color texto = Color(0xFF212121);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Informe 2',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        scaffoldBackgroundColor: AppColors.background,
        primaryColor: AppColors.primary,
        useMaterial3: true,
      ),
      // Ruta inicial de la aplicación
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/home': (context) => const HomeScreen(),
        '/problema1': (context) => const Problema1View(),
        '/problema49': (context) => const Problema49Screen(),
        '/problema410': (context) => const Problema410View(),
        '/problema412': (context) => const Problema412View(),
        '/problema413': (context) => const Problema413View(),
      },
    );
  }
}

// Pantalla temporal para problemas aún no implementados
class _PantallaProximamente extends StatelessWidget {
  final String titulo;
  const _PantallaProximamente({required this.titulo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: Text(titulo, style: const TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: const Center(
        child: Text(
          'Próximamente...',
          style: TextStyle(
            fontSize: 22,
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
