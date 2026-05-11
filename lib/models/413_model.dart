class Venta {
  final double monto;

  Venta({required this.monto});
}

class VentasModel {
  final List<Venta> ventas;

  VentasModel({required this.ventas});

  int get ventasMenorIgual10000 {
    return ventas.where((venta) => venta.monto <= 10000).length;
  }

  int get ventasEntre10000y20000 {
    return ventas
        .where((venta) => venta.monto > 10000 && venta.monto < 20000)
        .length;
  }

  int get ventasMayorIgual20000 {
    return ventas.where((venta) => venta.monto >= 20000).length;
  }

  double get montoMenorIgual10000 {
    return ventas
        .where((venta) => venta.monto <= 10000)
        .fold(0, (suma, venta) => suma + venta.monto);
  }

  double get montoEntre10000y20000 {
    return ventas
        .where((venta) => venta.monto > 10000 && venta.monto < 20000)
        .fold(0, (suma, venta) => suma + venta.monto);
  }

  double get montoMayorIgual20000 {
    return ventas
        .where((venta) => venta.monto >= 20000)
        .fold(0, (suma, venta) => suma + venta.monto);
  }

  double get montoGlobal {
    return ventas.fold(0, (suma, venta) => suma + venta.monto);
  }
}