class Denominacion {
  final double valor;
  final int cantidad;

  Denominacion({required this.valor, required this.cantidad});

  double get subtotal => valor * cantidad;
}

class CajaRegistradoraModel {
  final List<Denominacion> denominaciones;

  CajaRegistradoraModel({required this.denominaciones});

  double calcularTotal() {
    return denominaciones.fold(0, (sum, item) => sum + item.subtotal);
  }
}
