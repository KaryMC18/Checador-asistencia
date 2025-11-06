
class Profesor {
  final String nprofesor;
  final String nombre;
  final String carrera;
  Profesor({required this.nprofesor, required this.nombre, this.carrera = ''});

  Map<String, Object?> toMap() => {
    'NPROFESOR': nprofesor, 'NOMBRE': nombre, 'CARRERA': carrera
  };

  static Profesor fromMap(Map<String, Object?> m) => Profesor(
    nprofesor: m['NPROFESOR'] as String,
    nombre:    m['NOMBRE'] as String,
    carrera:   (m['CARRERA'] ?? '') as String,
  );
}
