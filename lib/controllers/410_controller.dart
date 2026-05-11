import '../models/410_model.dart';

class Problema410Controller {
  final List<SalonPromedio> _salones = [];

  List<SalonPromedio> get salones => _salones;

  void agregarSalon({
    required int numeroSalon,
    required int cantidadEstudiantes,
    required double sumaEdades,
  }) {
    _salones.add(
      SalonPromedio(
        numeroSalon: numeroSalon,
        cantidadEstudiantes: cantidadEstudiantes,
        sumaEdades: sumaEdades,
      ),
    );
  }

  void limpiar() {
    _salones.clear();
  }

  double obtenerPromedioEscuela() {
    final modelo = PromedioEscuelaModel(salones: _salones);
    return modelo.promedioEscuela;
  }
}