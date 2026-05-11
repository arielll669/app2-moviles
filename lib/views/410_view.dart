import 'package:flutter/material.dart';
import '../main.dart';
import '../controllers/410_controller.dart';
import '../components/atoms/custom_button.dart';
import '../components/atoms/custom_text.dart';
import '../components/molecules/input_with_label.dart';
import '../components/molecules/result_card.dart';

class Problema410View extends StatefulWidget {
  const Problema410View({super.key});

  @override
  State<Problema410View> createState() => _Problema410ViewState();
}

class _Problema410ViewState extends State<Problema410View> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _estudiantesController =
      TextEditingController();
  final TextEditingController _sumaEdadesController =
      TextEditingController();

  final Problema410Controller _controller = Problema410Controller();

  void _agregarSalon() {
    if (_formKey.currentState!.validate()) {
      final int cantidadEstudiantes =
          int.parse(_estudiantesController.text);

      final double sumaEdades =
          double.parse(_sumaEdadesController.text);

      setState(() {
        _controller.agregarSalon(
          numeroSalon: _controller.salones.length + 1,
          cantidadEstudiantes: cantidadEstudiantes,
          sumaEdades: sumaEdades,
        );
      });

      _estudiantesController.clear();
      _sumaEdadesController.clear();
      FocusScope.of(context).unfocus();
    }
  }

  void _limpiar() {
    setState(() {
      _controller.limpiar();
    });

    _estudiantesController.clear();
    _sumaEdadesController.clear();
  }

  @override
  void dispose() {
    _estudiantesController.dispose();
    _sumaEdadesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final promedioEscuela = _controller.obtenerPromedioEscuela();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          'Problema 4.10 — Promedio de Edades',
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
              text: 'Ingrese los datos de cada salón',
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
            const SizedBox(height: 16),

            Form(
              key: _formKey,
              child: Column(
                children: [
                  InputWithLabel(
                    label: 'Cantidad de estudiantes',
                    controller: _estudiantesController,
                    keyboardType: TextInputType.number,
                    validator: (v) {
                      if (v == null || v.isEmpty) {
                        return 'Ingrese la cantidad';
                      }
                      if (int.tryParse(v) == null) {
                        return 'Ingrese un número entero';
                      }
                      if (int.parse(v) <= 0) {
                        return 'Debe ser mayor a 0';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),
                  InputWithLabel(
                    label: 'Suma total de edades del salón',
                    controller: _sumaEdadesController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    validator: (v) {
                      if (v == null || v.isEmpty) {
                        return 'Ingrese la suma de edades';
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
                ],
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    label: 'Agregar salón',
                    onPressed: _agregarSalon,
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

            if (_controller.salones.isNotEmpty) ...[
              const CustomText(
                text: 'Promedios por salón:',
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
              const SizedBox(height: 8),

              Expanded(
                child: ListView.builder(
                  itemCount: _controller.salones.length,
                  itemBuilder: (context, index) {
                    final salon = _controller.salones[index];

                    return ResultCard(
                      titulo: 'Salón ${salon.numeroSalon}',
                      valor:
                          '${salon.promedioSalon.toStringAsFixed(2)} años',
                    );
                  },
                ),
              ),

              const SizedBox(height: 12),

              ResultCard(
                titulo: 'Promedio de toda la escuela',
                valor: '${promedioEscuela.toStringAsFixed(2)} años',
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