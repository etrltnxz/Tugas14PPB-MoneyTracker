import 'package:flutter_test/flutter_test.dart';
import 'package:money_tracker/models/transaction.dart';

void main() {
  test('TC-08: saldo = total pemasukan - total pengeluaran', () {
    final list = [
      TransactionModel(
        title: 'Gaji',
        type: TransactionType.income,
        category: 'Gaji',
        amount: 2000000,
        date: DateTime(2026, 11, 20),
      ),
      TransactionModel(
        title: 'Belanja',
        type: TransactionType.expense,
        category: 'Belanja',
        amount: 750000,
        date: DateTime(2026, 11, 21),
      ),
    ];
    expect(list.totalIncome, 2000000);
    expect(list.totalExpense, 750000);
    expect(list.balance, 1250000);
  });
}
