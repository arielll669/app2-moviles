import 'package:flutter/material.dart';
import '../atoms/custom_button.dart';
import '../../main.dart';

// Organismo: menú de navegación con todos los problemas de la app
class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  static const List<Map<String, String>> _problemas = [
    {'titulo': 'Problema 1',                    'ruta': '/problema1'},
    {'titulo': 'Problema 4.9 — Inversión',      'ruta': '/problema49'},
    {'titulo': 'Problema 4.10',                 'ruta': '/problema410'},
    {'titulo': 'Problema 4.12',                 'ruta': '/problema412'},
    {'titulo': 'Problema 4.13',                 'ruta': '/problema413'},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: _problemas.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final problema = _problemas[index];
        // Destacar el problema 4.9 con color accent
        final color =
            (problema['ruta'] == '/problema49' || problema['ruta'] == '/problema1' || problema['ruta'] == '/problema412') ? AppColors.accent : AppColors.primary;
        return CustomButton(
          label: problema['titulo']!,
          onPressed: () => Navigator.pushNamed(context, problema['ruta']!),
          color: color,
        );
      },
    );
  }
}
