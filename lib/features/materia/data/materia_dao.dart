
import '../../../core/db/app_database.dart';
import '../model/materia.dart';
import 'package:sqflite/sqflite.dart';

class MateriaDao {
  Future<int> insert(Materia m) async {
    final db = await AppDatabase().database;
    return db.insert('Materia', m.toMap(), conflictAlgorithm: ConflictAlgorithm.abort);
  }
  Future<int> update(Materia m) async {
    final db = await AppDatabase().database;
    return db.update('Materia', m.toMap(), where: 'NMAT=?', whereArgs: [m.nmat]);
  }
  Future<int> delete(String nmat) async {
    final db = await AppDatabase().database;
    return db.delete('Materia', where: 'NMAT=?', whereArgs: [nmat]);
  }
  Future<List<Materia>> getAll([String q='']) async {
    final db = await AppDatabase().database;
    final rows = await db.query('Materia',
      where: q.isEmpty? null : 'DESCRIPCION LIKE ?',
      whereArgs: q.isEmpty? null : ['%$q%'],
      orderBy: 'DESCRIPCION');
    return rows.map((e)=>Materia.fromMap(e)).toList();
  }
}
