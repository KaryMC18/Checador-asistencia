
class Materia {
  final String nmat;
  final String descripcion;
  Materia({required this.nmat, required this.descripcion});

  Map<String, Object?> toMap() => {
    'NMAT': nmat, 'DESCRIPCION': descripcion
  };

  static Materia fromMap(Map<String, Object?> m) => Materia(
    nmat: m['NMAT'] as String,
    descripcion: m['DESCRIPCION'] as String,
  );
}
