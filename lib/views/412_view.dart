import 'package:flutter/material.dart';
import '../main.dart';
import '../controllers/412_controller.dart';
import '../components/atoms/custom_button.dart';
import '../components/atoms/custom_text.dart';
import '../components/molecules/input_with_label.dart';
import '../components/molecules/result_card.dart';

class Problema412View extends StatefulWidget {
  const Problema412View({super.key});

  @override
  State<Problema412View> createState() => _Problema412ViewState();
}

class _Problema412ViewState extends State<Problema412View> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _valorController = TextEditingController();
  final TextEditingController _cantidadController = TextEditingController();
  final CajaRegistradoraController _controller = CajaRegistradoraController();

  void _agregar() {
    if (_formKey.currentState!.validate()) {
      final double valor = double.parse(_valorController.text);
      final int cantidad = int.parse(_cantidadController.text);
      
      setState(() {
        _controller.agregarDenominacion(valor, cantidad);
      });
      
      _valorController.clear();
      _cantidadController.clear();
      FocusScope.of(context).unfocus();
    }
  }

  void _limpiar() {
    setState(() {
      _controller.limpiar();
    });
  }

  @override
  void dispose() {
    _valorController.dispose();
    _cantidadController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final total = _controller.obtenerTotal();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'Problema 4.12 — Caja Registradora',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const CustomText(
              text: 'Ingrese el valor y cantidad de billetes/monedas',
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
            const SizedBox(height: 16),
            Form(
              key: _formKey,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: InputWithLabel(
                      label: 'Valor (\$)',
                      controller: _valorController,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      validator: (v) {
                        if (v == null || v.isEmpty) return 'Requerido';
                        if (double.tryParse(v) == null) return 'Inválido';
                        if (double.parse(v) <= 0) return 'Mayor a 0';
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: InputWithLabel(
                      label: 'Cantidad',
                      controller: _cantidadController,
                      keyboardType: TextInputType.number,
                      validator: (v) {
                        if (v == null || v.isEmpty) return 'Requerido';
                        if (int.tryParse(v) == null) return 'Inválido';
                        if (int.parse(v) <= 0) return 'Mayor a 0';
                        return null;
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    label: 'Agregar',
                    onPressed: _agregar,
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
            if (_controller.items.isNotEmpty) ...[
              const CustomText(
                text: 'Desglose:',
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
              const SizedBox(height: 8),
              Expanded(
                child: ListView.builder(
                  itemCount: _controller.items.length,
                  itemBuilder: (context, index) {
                    final item = _controller.items[index];
                    return ResultCard(
                      titulo: '${item.cantidad} x \$${item.valor.toStringAsFixed(2)}',
                      valor: '\$${item.subtotal.toStringAsFixed(2)}',
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              ResultCard(
                titulo: 'Total en Caja:',
                valor: '\$${total.toStringAsFixed(2)}',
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
    );
  }
}
