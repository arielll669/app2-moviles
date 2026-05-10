class Problema1Model {
  final double montoCompra;
  final double sueldoBase;
  final double porcentajeComision;

  Problema1Model({
    required this.montoCompra,
    required this.sueldoBase,
    required this.porcentajeComision,
  });

  double get subtotal => montoCompra;
  double get descuento => montoCompra > 2000 ? montoCompra * 0.20 : 0.0;
  double get montoConDescuento => montoCompra - descuento;
  double get iva => montoConDescuento * 0.15;
  double get totalFactura => montoConDescuento + iva;

  double get comisionVendedor => totalFactura * (porcentajeComision / 100);
  double get sueldoTotalVendedor => sueldoBase + comisionVendedor;
}
