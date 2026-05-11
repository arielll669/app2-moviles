import '../models/413_model.dart';

class Problema413Controller {
  final List<Venta> _ventas = [];

  List<Venta> get ventas => _ventas;

  void agregarVenta(double monto) {
    _ventas.add(Venta(monto: monto));
  }

  void limpiar() {
    _ventas.clear();
  }

  VentasModel obtenerResumen() {
    return VentasModel(ventas: _ventas);
  }
}