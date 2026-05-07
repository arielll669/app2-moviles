import '../models/inversion_model.dart';

// Controlador para el Problema 4.9 — Inversión Bancaria
class InversionController {
  // Instancia el modelo y retorna la lista de totales acumulados por año
  List<double> calcular(double deposito, int numAnios) {
    final modelo = InversionModel(
      depositoMensual: deposito,
      numAnios: numAnios,
    );
    return modelo.calcularInversionFinal();
  }
}
