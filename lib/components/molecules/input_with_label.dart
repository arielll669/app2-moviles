import 'package:flutter/material.dart';
import '../atoms/custom_text.dart';
import '../atoms/custom_text_field.dart';
import '../../main.dart';

// Molécula: etiqueta + campo de texto combinados
class InputWithLabel extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;

  const InputWithLabel({
    super.key,
    required this.label,
    required this.controller,
    this.keyboardType = TextInputType.text,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          text: label,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppColors.primary,
        ),
        const SizedBox(height: 6),
        CustomTextField(
          hintText: 'Ingresa $label',
          controller: controller,
          keyboardType: keyboardType,
          validator: validator,
        ),
      ],
    );
  }
}
