
import '../../../core/db/app_database.dart';
import 'package:sqflite/sqflite.dart';

class AsistenciaDao {
  Future<void> marcar(int nhorario, DateTime fecha, bool presente) async {
    final db = await AppDatabase().database;
    final f = fecha.toIso8601String().substring(0,10);
    final updated = await db.update('Asistencia', {'ASISTENCIA': presente ? 1 : 0},
        where: 'NHORARIO=? AND FECHA=?', whereArgs: [nhorario, f]);
    if (updated==0) {
      await db.insert('Asistencia', {'NHORARIO': nhorario, 'FECHA': f, 'ASISTENCIA': presente ? 1 : 0});
    }
  }
}
