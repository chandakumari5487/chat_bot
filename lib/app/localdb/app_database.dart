import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class AppDatabase {
  AppDatabase._();
  static final AppDatabase instance = AppDatabase._();

  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), 'pdf_chat.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE sessions(
            id TEXT PRIMARY KEY,
            fileName TEXT,
            extractedText TEXT,
            createdAt TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE messages(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            sessionId TEXT,
            text TEXT,
            isUser INTEGER,
            createdAt TEXT
          )
        ''');
      },
    );
  }

  Future<void> insertSession(Map<String, dynamic> data) async {
    final db = await database;
    await db.insert('sessions', data);
  }

  Future<List<Map<String, dynamic>>> getSessions() async {
    final db = await database;
    return db.query('sessions', orderBy: 'createdAt DESC');
  }

  Future<void> insertMessage(Map<String, dynamic> data) async {
    final db = await database;
    await db.insert('messages', data);
  }

  Future<List<Map<String, dynamic>>> getMessages(String sessionId) async {
    final db = await database;
    return db.query(
      'messages',
      where: 'sessionId=?',
      whereArgs: [sessionId],
      orderBy: 'id ASC',
    );
  }

  Future<void> deleteSession(String id) async {
    final db = await database;
    await db.delete('sessions', where: 'id=?', whereArgs: [id]);
    await db.delete('messages', where: 'sessionId=?', whereArgs: [id]);
  }
}
