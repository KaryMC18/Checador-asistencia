
class Horario {
  final int? nhorario;
  final String nprofesor;
  final String nmat;
  final String hora; // "08:00"
  final String edificio;
  final String salon;

  Horario({
    this.nhorario,
    required this.nprofesor,
    required this.nmat,
    required this.hora,
    required this.edificio,
    required this.salon,
  });

  Map<String, Object?> toMap() => {
    'NHORARIO': nhorario,
    'NPROFESOR': nprofesor,
    'NMAT': nmat,
    'HORA': hora,
    'EDIFICIO': edificio,
    'SALON': salon,
  };

  static Horario fromMap(Map<String, Object?> m) => Horario(
    nhorario: m['NHORARIO'] as int?,
    nprofesor: m['NPROFESOR'] as String,
    nmat: m['NMAT'] as String,
    hora: m['HORA'] as String,
    edificio: m['EDIFICIO'] as String,
    salon: m['SALON'] as String,
  );
}
