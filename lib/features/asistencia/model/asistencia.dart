
class Asistencia {
  final int? id;
  final int nhorario;
  final String fecha; // YYYY-MM-DD
  final int asistencia; // 1/0

  Asistencia({this.id, required this.nhorario, required this.fecha, required this.asistencia});

  Map<String, Object?> toMap() => {
    'IDASISTENCIA': id,
    'NHORARIO': nhorario,
    'FECHA': fecha,
    'ASISTENCIA': asistencia,
  };

  static Asistencia fromMap(Map<String, Object?> m) => Asistencia(
    id: m['IDASISTENCIA'] as int?,
    nhorario: m['NHORARIO'] as int,
    fecha: m['FECHA'] as String,
    asistencia: m['ASISTENCIA'] as int,
  );
}
