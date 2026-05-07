import 'package:flutter/material.dart';
import '../atoms/custom_text.dart';
import '../../main.dart';

// Molécula: tarjeta que muestra un título y su valor resultado
class ResultCard extends StatelessWidget {
  final String titulo;
  final String valor;

  const ResultCard({
    super.key,
    required this.titulo,
    required this.valor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomText(
              text: titulo,
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
            CustomText(
              text: valor,
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.accent,
            ),
          ],
        ),
      ),
    );
  }
}
