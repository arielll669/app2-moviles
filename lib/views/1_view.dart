import 'package:flutter/material.dart';
import '../controllers/1_controller.dart';
import '../models/1_model.dart';
import '../components/atoms/custom_text.dart';
import '../components/atoms/custom_button.dart';
import '../components/molecules/input_with_label.dart';
import '../components/molecules/result_card.dart';
import '../main.dart';

class Problema1View extends StatefulWidget {
  const Problema1View({super.key});

  @override
  State<Problema1View> createState() => _Problema1ViewState();
}

class _Problema1ViewState extends State<Problema1View> {
  final _compraController = TextEditingController();
  final _sueldoController = TextEditingController();
  final _comisionController = TextEditingController();
  final _controller = Problema1Controller();
  Problema1Model? _resultado;

  void _calcular() {
    final compra = double.tryParse(_compraController.text) ?? 0.0;
    final sueldo = double.tryParse(_sueldoController.text) ?? 0.0;
    final comision = double.tryParse(_comisionController.text) ?? 0.0;

    setState(() {
      _resultado = _controller.calcular(compra, sueldo, comision);
    });
  }

  void _limpiar() {
    _compraController.clear();
    _sueldoController.clear();
    _comisionController.clear();
    setState(() {
      _resultado = null;
    });
  }

  @override
  void dispose() {
    _compraController.dispose();
    _sueldoController.dispose();
    _comisionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Problema 1', style: TextStyle(color: Colors.white)),
        backgroundColor: AppColors.primary,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CustomText(
              text: 'Datos de la Venta',
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
            const SizedBox(height: 16),
            InputWithLabel(
              label: 'Monto de la Compra (\$)',
              controller: _compraController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
            ),
            const SizedBox(height: 12),
            InputWithLabel(
              label: 'Sueldo Base del Vendedor (\$)',
              controller: _sueldoController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
            ),
            const SizedBox(height: 12),
            InputWithLabel(
              label: 'Comisión del Vendedor (%)',
              controller: _comisionController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    label: 'Calcular',
                    onPressed: _calcular,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CustomButton(
                    label: 'Limpiar',
                    onPressed: _limpiar,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
            if (_resultado != null) ...[
              const SizedBox(height: 24),
              const Divider(),
              const SizedBox(height: 12),
              const CustomText(
                text: 'Factura de la Venta',
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
              const SizedBox(height: 12),
              ResultCard(
                titulo: 'Subtotal',
                valor: '\$${_resultado!.subtotal.toStringAsFixed(2)}',
              ),
              ResultCard(
                titulo: 'Descuento',
                valor: '\$${_resultado!.descuento.toStringAsFixed(2)}',
              ),
              ResultCard(
                titulo: 'Monto con Descuento',
                valor: '\$${_resultado!.montoConDescuento.toStringAsFixed(2)}',
              ),
              ResultCard(
                titulo: 'IVA (15%)',
                valor: '\$${_resultado!.iva.toStringAsFixed(2)}',
              ),
              ResultCard(
                titulo: 'Total Factura',
                valor: '\$${_resultado!.totalFactura.toStringAsFixed(2)}',
              ),
              const SizedBox(height: 16),
              const CustomText(
                text: 'Sueldo del Vendedor',
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
              const SizedBox(height: 12),
              ResultCard(
                titulo: 'Sueldo Base',
                valor: '\$${_resultado!.sueldoBase.toStringAsFixed(2)}',
              ),
              ResultCard(
                titulo: 'Comisión por Venta',
                valor: '\$${_resultado!.comisionVendedor.toStringAsFixed(2)}',
              ),
              ResultCard(
                titulo: 'Sueldo Total a Ganar',
                valor: '\$${_resultado!.sueldoTotalVendedor.toStringAsFixed(2)}',
              ),
            ],
          ],
        ),
      ),
    );
  }
}
