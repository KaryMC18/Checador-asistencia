
import '../../../core/db/app_database.dart';
import '../model/horario.dart';
import 'package:sqflite/sqflite.dart';

class HorarioDao {
  Future<int> insert(Horario h) async {
    final db = await AppDatabase().database;
    return db.insert('Horario', h.toMap(), conflictAlgorithm: ConflictAlgorithm.abort);
  }
  Future<int> update(Horario h) async {
    final db = await AppDatabase().database;
    return db.update('Horario', h.toMap(), where: 'NHORARIO=?', whereArgs: [h.nhorario]);
  }
  Future<int> delete(int nhorario) async {
    final db = await AppDatabase().database;
    return db.delete('Horario', where: 'NHORARIO=?', whereArgs: [nhorario]);
  }
  Future<List<Horario>> getAll() async {
    final db = await AppDatabase().database;
    final rows = await db.query('Horario', orderBy: 'HORA');
    return rows.map((e)=>Horario.fromMap(e)).toList();
  }
}
