import 'package:money_tracker/database/database_helper.dart';
import 'package:money_tracker/models/transaction.dart';

/// Penghubung antara UI dan database (CRUD).
class TransactionRepository {
  final DatabaseHelper _helper = DatabaseHelper.instance;

  /// READ: transaksi terbaru di atas.
  Future<List<TransactionModel>> getAll() async {
    final db = await _helper.database;
    final rows = await db.query(DatabaseHelper.table, orderBy: 'date DESC, id DESC');
    return rows.map(TransactionModel.fromMap).toList();
  }

  /// CREATE
  Future<int> insert(TransactionModel t) async {
    final db = await _helper.database;
    final map = t.toMap()..remove('id');
    return db.insert(DatabaseHelper.table, map);
  }

  /// UPDATE
  Future<int> update(TransactionModel t) async {
    final db = await _helper.database;
    return db.update(DatabaseHelper.table, t.toMap(),
        where: 'id = ?', whereArgs: [t.id]);
  }

  /// DELETE
  Future<int> delete(int id) async {
    final db = await _helper.database;
    return db.delete(DatabaseHelper.table, where: 'id = ?', whereArgs: [id]);
  }
}
