import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../Model/activity_model.dart';

class FitnessDB {
  static final FitnessDB instance = FitnessDB._init();
  static Database? _database;

  FitnessDB._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), 'fitness.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE activities(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            type TEXT,
            duration INTEGER,
            calories INTEGER,
            steps INTEGER,
            date TEXT
          )
        ''');
      },
    );
  }

  Future<void> insert(Activity activity) async {
    final db = await database;
    await db.insert('activities', activity.toMap());
  }

  Future<List<Activity>> getAll() async {
    final db = await database;
    final result = await db.query('activities');
    return result.map((e) => Activity.fromMap(e)).toList();
  }

  Future<void> delete(int id) async {
    final db = await database;
    await db.delete(
      'activities',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}