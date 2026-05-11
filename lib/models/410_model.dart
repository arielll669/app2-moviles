class SalonPromedio {
  final int numeroSalon;
  final int cantidadEstudiantes;
  final double sumaEdades;

  SalonPromedio({
    required this.numeroSalon,
    required this.cantidadEstudiantes,
    required this.sumaEdades,
  });

  double get promedioSalon {
    if (cantidadEstudiantes <= 0) return 0;
    return sumaEdades / cantidadEstudiantes;
  }
}

class PromedioEscuelaModel {
  final List<SalonPromedio> salones;

  PromedioEscuelaModel({required this.salones});

  double get promedioEscuela {
    int totalEstudiantes = 0;
    double totalEdades = 0;

    for (final salon in salones) {
      totalEstudiantes += salon.cantidadEstudiantes;
      totalEdades += salon.sumaEdades;
    }

    if (totalEstudiantes <= 0) return 0;
    return totalEdades / totalEstudiantes;
  }
}