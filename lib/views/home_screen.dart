import 'package:flutter/material.dart';
import '../main.dart';
import '../components/atoms/custom_text.dart';
import '../components/organisms/navigation_menu.dart';

// Pantalla principal: muestra el menú de navegación hacia cada problema
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        centerTitle: true,
        title: const Text(
          'Menú Principal',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 16),
            CustomText(
              text: 'Selecciona un problema',
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
            const SizedBox(height: 20),
            const Expanded(child: NavigationMenu()),
          ],
        ),
      ),
    );
  }
}
