
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as p;
import 'package:flutter/services.dart' show rootBundle;

class AppDatabase {
  static final AppDatabase _i = AppDatabase._();
  AppDatabase._();
  factory AppDatabase() => _i;

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    final dbPath = await getDatabasesPath();
    final path = p.join(dbPath, 'asistencias.db');

    _db = await openDatabase(
      path,
      version: 1,
      onConfigure: (db) async => await db.execute('PRAGMA foreign_keys = ON'),
      onCreate: (db, v) async {
        final schema = await rootBundle.loadString('assets/sql/schema.sql');
        final statements = schema.split(';').map((s) => s.trim()).where((s) => s.isNotEmpty);
        for (final s in statements) {
          await db.execute(s);
        }
      },
    );
    return _db!;
  }
}
