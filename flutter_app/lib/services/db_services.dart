import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/keypoints_entry.dart';

class DBService {
  static final DBService _instance = DBService._internal();
  factory DBService() => _instance;
  DBService._internal();
  static Database? _db;
  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  Future<Database> _initDB() async {
    final dir = await getApplicationDocumentsDirectory();
    final path = join(dir.path, 'mediapipe.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
 CREATE TABLE entries (
 id TEXT PRIMARY KEY,
 imagePath TEXT,
 keypoints TEXT,
 timestamp TEXT,
 synced INTEGER
 )
 ''');
        await db.execute('''
 CREATE TABLE logs (
 id TEXT PRIMARY KEY,
 timestamp TEXT,
 level TEXT,
 message TEXT
 )
 ''');
      },
    );
  }

  Future<void> insertEntry(KeypointsEntry entry) async {
    final database = await db;
    await database.insert(
      'entries',
      entry.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<KeypointsEntry>> getAllEntries() async {
    final database = await db;
    final rows = await database.query('entries', orderBy: 'timestamp DESC');
    return rows.map((r) => KeypointsEntry.fromMap(r)).toList();
  }

  Future<void> updateEntrySync(
    String id,
    bool synced, [
    String? imagePath,
  ]) async {
    final database = await db;
    final m = {'synced': synced ? 1 : 0};
    if (imagePath != null) m['imagePath'] = imagePath as int;
    await database.update('entries', m, where: 'id = ?', whereArgs: [id]);
  }

  Future<void> insertLog(
    String id,
    String timestamp,
    String level,
    String message,
  ) async {
    final database = await db;
    await database.insert('logs', {
      'id': id,
      'timestamp': timestamp,
      'level': level,
      'message': message,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<Map<String, dynamic>>> getLogs() async {
    final database = await db;
    return await database.query('logs', orderBy: 'timestamp DESC');
  }
}
