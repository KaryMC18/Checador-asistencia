
import '../../../core/db/app_database.dart';
import '../model/profesor.dart';
import 'package:sqflite/sqflite.dart';

class ProfesorDao {
  Future<int> insert(Profesor p) async {
    final db = await AppDatabase().database;
    return db.insert('Profesor', p.toMap(), conflictAlgorithm: ConflictAlgorithm.abort);
  }

  Future<int> update(Profesor p) async {
    final db = await AppDatabase().database;
    return db.update('Profesor', p.toMap(), where: 'NPROFESOR=?', whereArgs: [p.nprofesor]);
  }

  Future<int> delete(String nprofesor) async {
    final db = await AppDatabase().database;
    return db.delete('Profesor', where: 'NPROFESOR=?', whereArgs: [nprofesor]);
  }

  Future<List<Profesor>> getAll([String q = '']) async {
    final db = await AppDatabase().database;
    final rows = await db.query('Profesor',
        where: q.isEmpty ? null : 'NOMBRE LIKE ?',
        whereArgs: q.isEmpty ? null : ['%$q%'],
        orderBy: 'NOMBRE');
    return rows.map((e) => Profesor.fromMap(e)).toList();
  }
}
