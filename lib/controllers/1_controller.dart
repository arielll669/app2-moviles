import '../models/1_model.dart';

class Problema1Controller {
  Problema1Model calcular(double compra, double sueldo, double comision) {
    return Problema1Model(
      montoCompra: compra,
      sueldoBase: sueldo,
      porcentajeComision: comision,
    );
  }
}
