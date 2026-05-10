import '../models/412_model.dart';

class CajaRegistradoraController {
  final List<Denominacion> _items = [];

  List<Denominacion> get items => _items;

  void agregarDenominacion(double valor, int cantidad) {
    _items.add(Denominacion(valor: valor, cantidad: cantidad));
  }

  void limpiar() {
    _items.clear();
  }

  double obtenerTotal() {
    final caja = CajaRegistradoraModel(denominaciones: _items);
    return caja.calcularTotal();
  }
}
