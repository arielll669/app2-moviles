import 'package:flutter/material.dart';
import '../main.dart';
import '../controllers/inversion_controller.dart';
import '../components/atoms/custom_button.dart';
import '../components/atoms/custom_text.dart';
import '../components/molecules/input_with_label.dart';
import '../components/molecules/result_card.dart';

class Problema49Screen extends StatefulWidget {
  const Problema49Screen({super.key});

  @override
  State<Problema49Screen> createState() => _Problema49ScreenState();
}

class _Problema49ScreenState extends State<Problema49Screen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _depositoController = TextEditingController();
  final TextEditingController _aniosController = TextEditingController();
  final InversionController _controller = InversionController();

  List<double> _resultados = [];

  void _calcular() {
    if (_formKey.currentState!.validate()) {
      final double deposito = double.parse(_depositoController.text);
      final int numAnios = int.parse(_aniosController.text);
      setState(() {
        _resultados = _controller.calcular(deposito, numAnios);
      });
    }
  }

  @override
  void dispose() {
    _depositoController.dispose();
    _aniosController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'Problema 4.9 — Inversión',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CustomText(
                text: 'Datos de inversión (tasa anual: 10%)',
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
              const SizedBox(height: 16),
              InputWithLabel(
                label: 'Depósito mensual (pesos)',
                controller: _depositoController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Ingresa el depósito';
                  if (double.tryParse(v) == null) return 'Número inválido';
                  if (double.parse(v) <= 0) return 'Debe ser mayor a 0';
                  return null;
                },
              ),
              const SizedBox(height: 14),
              InputWithLabel(
                label: 'Número de años',
                controller: _aniosController,
                keyboardType: TextInputType.number,
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Ingresa los años';
                  if (int.tryParse(v) == null) return 'Número entero inválido';
                  if (int.parse(v) <= 0) return 'Debe ser mayor a 0';
                  return null;
                },
              ),
              const SizedBox(height: 20),
              CustomButton(label: 'Calcular', onPressed: _calcular),
              const SizedBox(height: 20),
              if (_resultados.isNotEmpty) ...[
                CustomText(
                  text: 'Resultados por año:',
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: ListView.builder(
                    itemCount: _resultados.length,
                    itemBuilder: (context, index) => ResultCard(
                      titulo: 'Año ${index + 1}',
                      valor: '\$${_resultados[index].toStringAsFixed(2)}',
                    ),
                  ),
                ),
              ] else
                const Spacer(),
              const SizedBox(height: 12),
              CustomButton(
                label: 'Volver',
                onPressed: () => Navigator.pop(context),
                color: Colors.grey.shade600,
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
