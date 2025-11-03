import 'package:flutter/material.dart';
import '../data/db_helper.dart';
import '../models/punch.dart';
import '../models/transfer.dart';
import 'package:intl/intl.dart';

class TimbratureProvider extends ChangeNotifier {
  final DBHelper _db = DBHelper();

  List<Punch> _punches = [];
  List<Transfer> _transfers = [];

  List<Punch> get punches => _punches;
  List<Transfer> get transfers => _transfers;

  Future<void> loadAll() async {
    final pmaps = await _db.getAllPunches();
    _punches = pmaps.map((m) => Punch.fromMap(m)).toList();
    final tmaps = await _db.getAllTransfers();
    _transfers = tmaps.map((m) => Transfer.fromMap(m)).toList();
    notifyListeners();
  }

  Future<void> addPunch(Punch p) async {
    await _db.insertPunch(p.toMap());
    await loadAll();
  }

  Future<void> addTransfer(Transfer t) async {
    await _db.insertTransfer(t.toMap());
    await loadAll();
  }

  Punch? get lastPunch => _punches.isNotEmpty ? _punches.first : null;

  Future<List<Punch>> punchesForMonth(int year, int month) async {
    final p = await _db.getPunchesInMonth(year, month);
    return p.map((m) => Punch.fromMap(m)).toList();
  }

  Future<List<Transfer>> transfersForMonth(int year, int month) async {
    final t = await _db.getTransfersInMonth(year, month);
    return t.map((m) => Transfer.fromMap(m)).toList();
  }

  List<Punch> punchesForDay(DateTime date) {
    final df = DateFormat('yyyy-MM-dd');
    return _punches.where((p) => df.format(p.timestamp) == df.format(date)).toList();
  }
}
