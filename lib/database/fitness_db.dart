import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class FitnessDb {
  static final FitnessDb _instance = FitnessDb._internal();
  static Database? _database;

  static const String usersTable = 'users';
  factory FitnessDb() => _instance;

  FitnessDb._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = '${await getDatabasesPath()}fitness.db';
    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  // Create all tables
  Future<void> _onCreate(Database db, int version) async {
    await _createUsersTable(db);
  }

  Future<void> _createUsersTable(Database db) async {
    await db.execute('''
      CREATE TABLE $usersTable (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        email TEXT,
        gender TEXT,
        country TEXT,
        focus_area TEXT,
        age INTEGER,
        height INTEGER,
        weight INTEGER,
        activity_level TEXT,
        workout_goal TEXT,
        motivation TEXT,
        push_ups_type TEXT,
        push_ups_min INTEGER,
        push_ups_max INTEGER,
        weekly_workout_plan INTEGER,
        profile_image TEXT,
        created_at TEXT DEFAULT CURRENT_TIMESTAMP,
        updated_at TEXT DEFAULT CURRENT_TIMESTAMP
      )
    ''');
  }

  // Close database
  Future<void> close() async {
    final db = await database;
    await db.close();
    _database = null;
  }

  // Clear all data
  Future<void> clearAllData() async {
    final db = await database;
    await db.delete('users');
  }

  // Delete database
  Future<void> deleteDatabase() async {
    String path = join(await getDatabasesPath(), 'fitness.db');
    await databaseFactory.deleteDatabase(path);
    _database = null;
  }

  Future<int> insert(String table, Map<String, dynamic> data) async {
    final db = await database;
    return await db.insert(table, data);
  }

  Future<int> delete(String table, int id) async {
    final db = await database;
    return await db.delete(table, where: 'id = ?', whereArgs: [id]);
  }

  Future<int> update({
    String? table,
    Map<String, Object?>? values,
    String? where,
    List<Object?>? whereArgs,
    ConflictAlgorithm? conflictAlgorithm,
    String? sql,
  }) async {
    final db = await database;

    if (table != null) {
      return await db.update(
        table,
        values!,
        where: where,
        whereArgs: whereArgs,
        conflictAlgorithm: conflictAlgorithm,
      );
    } else {
      return await db.rawUpdate(sql ?? '', whereArgs);
    }
  }

  Future<List<Map<String, dynamic>>> getAll({
    String? table,
    String? sql,
    String? where,
    List<Object?>? whereArgs,
  }) async {
    final db = await database;

    if (table != null) {
      return await db.query(table, where: where, whereArgs: whereArgs);
    } else {
      return await db.rawQuery(sql ?? '');
    }
  }
}
