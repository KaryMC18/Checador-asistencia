
import '../../../core/db/app_database.dart';

class ReportesRepo {
  Future<List<Map<String, Object?>>> profesores8amUD() async {
    final db = await AppDatabase().database;
    return db.rawQuery('''
      SELECT DISTINCT p.NPROFESOR, p.NOMBRE
      FROM Horario h
      JOIN Profesor p ON p.NPROFESOR = h.NPROFESOR
      WHERE h.HORA = '08:00' AND h.EDIFICIO = 'UD'
      ORDER BY p.NOMBRE
    ''');
  }

  Future<List<Map<String, Object?>>> asistentesPorFecha(String yyyyMmDd) async {
    final db = await AppDatabase().database;
    return db.rawQuery('''
      SELECT DISTINCT p.NOMBRE
      FROM Asistencia a
      JOIN Horario h ON h.NHORARIO = a.NHORARIO
      JOIN Profesor p ON p.NPROFESOR = h.NPROFESOR
      WHERE a.FECHA = ? AND a.ASISTENCIA = 1
      ORDER BY p.NOMBRE
    ''', [yyyyMmDd]);
  }

  Future<List<Map<String, Object?>>> agendaHoy() async {
    final db = await AppDatabase().database;
    return db.rawQuery('''
      SELECT h.NHORARIO, p.NOMBRE AS Profesor, m.DESCRIPCION AS Materia,
             h.HORA, h.EDIFICIO, h.SALON,
             COALESCE(a.ASISTENCIA, -1) AS Estado
      FROM Horario h
      JOIN Profesor p ON p.NPROFESOR = h.NPROFESOR
      JOIN Materia  m ON m.NMAT = h.NMAT
      LEFT JOIN Asistencia a ON a.NHORARIO = h.NHORARIO AND a.FECHA = date('now')
      ORDER BY h.HORA
    ''');
  }
}
