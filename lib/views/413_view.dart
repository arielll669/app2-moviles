import 'package:flutter/material.dart';
import '../main.dart';
import '../controllers/413_controller.dart';
import '../components/atoms/custom_button.dart';
import '../components/atoms/custom_text.dart';
import '../components/molecules/input_with_label.dart';
import '../components/molecules/result_card.dart';

class Problema413View extends StatefulWidget {
  const Problema413View({super.key});

  @override
  State<Problema413View> createState() => _Problema413ViewState();
}

class _Problema413ViewState extends State<Problema413View> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _ventaController = TextEditingController();

  final Problema413Controller _controller = Problema413Controller();

  void _agregarVenta() {
    if (_formKey.currentState!.validate()) {
      final double monto = double.parse(_ventaController.text);

      setState(() {
        _controller.agregarVenta(monto);
      });

      _ventaController.clear();
      FocusScope.of(context).unfocus();
    }
  }

  void _limpiar() {
    setState(() {
      _controller.limpiar();
    });

    _ventaController.clear();
  }

  @override
  void dispose() {
    _ventaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final resumen = _controller.obtenerResumen();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'Problema 4.13 — Clasificación de Ventas',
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
            const CustomText(
              text: 'Ingrese el monto de cada venta',
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
            const SizedBox(height: 16),

            Form(
              key: _formKey,
              child: InputWithLabel(
                label: 'Monto de la venta',
                controller: _ventaController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                validator: (v) {
                  if (v == null || v.isEmpty) {
                    return 'Ingrese el monto';
                  }
                  if (double.tryParse(v) == null) {
                    return 'Ingrese un número válido';
                  }
                  if (double.parse(v) <= 0) {
                    return 'Debe ser mayor a 0';
                  }
                  return null;
                },
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    label: 'Agregar venta',
                    onPressed: _agregarVenta,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CustomButton(
                    label: 'Limpiar',
                    onPressed: _limpiar,
                    color: Colors.redAccent,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            if (_controller.ventas.isNotEmpty) ...[
              const CustomText(
                text: 'Resumen de ventas:',
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
              const SizedBox(height: 8),

              ResultCard(
                titulo: 'Total de ventas registradas',
                valor: '${_controller.ventas.length}',
              ),
              ResultCard(
                titulo: 'Ventas ≤ \$10,000',
                valor: '${resumen.ventasMenorIgual10000}',
              ),
              ResultCard(
                titulo: 'Monto ≤ \$10,000',
                valor:
                    '\$${resumen.montoMenorIgual10000.toStringAsFixed(2)}',
              ),
              ResultCard(
                titulo: 'Ventas > \$10,000 y < \$20,000',
                valor: '${resumen.ventasEntre10000y20000}',
              ),
              ResultCard(
                titulo: 'Monto > \$10,000 y < \$20,000',
                valor:
                    '\$${resumen.montoEntre10000y20000.toStringAsFixed(2)}',
              ),
              ResultCard(
                titulo: 'Ventas ≥ \$20,000',
                valor: '${resumen.ventasMayorIgual20000}',
              ),
              ResultCard(
                titulo: 'Monto ≥ \$20,000',
                valor:
                    '\$${resumen.montoMayorIgual20000.toStringAsFixed(2)}',
              ),
              ResultCard(
                titulo: 'Monto global',
                valor: '\$${resumen.montoGlobal.toStringAsFixed(2)}',
              ),

              const SizedBox(height: 16),

              Expanded(
                child: ListView.builder(
                  itemCount: _controller.ventas.length,
                  itemBuilder: (context, index) {
                    final venta = _controller.ventas[index];

                    return ResultCard(
                      titulo: 'Venta ${index + 1}',
                      valor: '\$${venta.monto.toStringAsFixed(2)}',
                    );
                  },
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
          ],
        ),
      ),
    );
  }
}