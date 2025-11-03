import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;
  DBHelper._internal();

  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _init();
    return _db!;
  }

  Future<Database> _init() async {
    Directory documentsDirectory = await getApplicationDocumentsDirectory();
    String path = join(documentsDirectory.path, "timbrature.db");
    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE punches(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        timestamp TEXT NOT NULL,
        kind TEXT NOT NULL,
        latitude REAL,
        longitude REAL
      )
    ''');
    await db.execute('''
      CREATE TABLE transfers(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        type TEXT NOT NULL,
        start TEXT NOT NULL,
        end TEXT NOT NULL,
        location TEXT NOT NULL,
        notes TEXT,
        over200km INTEGER DEFAULT 0,
        under200km INTEGER DEFAULT 0,
        before7 INTEGER DEFAULT 0,
        after20 INTEGER DEFAULT 0,
        overnight INTEGER DEFAULT 0
      )
    ''');
  }

  // --- Punches CRUD
  Future<int> insertPunch(Map<String, dynamic> map) async {
    final db = await database;
    return await db.insert('punches', map);
  }

  Future<List<Map<String, dynamic>>> getPunchesInMonth(int year, int month) async {
    final db = await database;
    String start = DateTime(year, month, 1).toIso8601String();
    String end = DateTime(year, month + 1, 1).toIso8601String();
    return await db.query('punches', where: 'timestamp >= ? AND timestamp < ?', whereArgs: [start, end], orderBy: 'timestamp ASC');
  }

  Future<List<Map<String, dynamic>>> getAllPunches() async {
    final db = await database;
    return await db.query('punches', orderBy: 'timestamp DESC');
  }

  // --- Transfers CRUD
  Future<int> insertTransfer(Map<String, dynamic> map) async {
    final db = await database;
    return await db.insert('transfers', map);
  }

  Future<List<Map<String, dynamic>>> getTransfersInMonth(int year, int month) async {
    final db = await database;
    String start = DateTime(year, month, 1).toIso8601String();
    String end = DateTime(year, month + 1, 1).toIso8601String();
    return await db.query('transfers', where: 'start >= ? AND start < ?', whereArgs: [start, end], orderBy: 'start ASC');
  }

  Future<List<Map<String, dynamic>>> getAllTransfers() async {
    final db = await database;
    return await db.query('transfers', orderBy: 'start DESC');
  }
}
