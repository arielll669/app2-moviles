// Modelo para el Problema 4.9 — Inversión Bancaria
class InversionModel {
  final double depositoMensual;
  final double tasaAnual;
  final int numAnios; 

  InversionModel({
    required this.depositoMensual,
    required this.numAnios,
    this.tasaAnual = 0.10,
  });


  List<double> calcularInversionFinal() {
    final List<double> resultados = [];
    double totalAcumulado = 0;

    for (int i = 0; i < numAnios; i++) {
      totalAcumulado += depositoMensual * 12;
      totalAcumulado *= (1 + tasaAnual);
      resultados.add(totalAcumulado);
    }

    return resultados;
  }
}
