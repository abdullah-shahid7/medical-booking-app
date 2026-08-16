import 'dart:async';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  DatabaseHelper._privateConstructor();
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final path = join(await getDatabasesPath(), 'booking_app.db');
    return openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE Signup (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        dateofbirth TEXT,
        mobilenumber TEXT,
        email TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL,
        picture TEXT
      )
    ''');
  }

  Future<Map<String, dynamic>?> getUserById(int id) async {
    final db = await database;
    final result = await db.query(
      'Signup',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    return result.isNotEmpty ? result.first : null;
  }

  Future<int> updateUserProfile({
    required int id,
    required String name,
    required String email,
    String? password,
    String? picture,
  }) async {
    final db = await database;

    final values = <String, dynamic>{'name': name, 'email': email};

    if (password != null && password.trim().isNotEmpty) {
      values['password'] = password.trim();
    }
    if (picture != null) {
      values['picture'] = picture;
    }

    return db.update('Signup', values, where: 'id = ?', whereArgs: [id]);
  }
}
