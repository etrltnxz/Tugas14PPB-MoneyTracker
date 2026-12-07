import 'package:flutter_test/flutter_test.dart';
import 'package:money_tracker/models/financial_summary.dart';
import 'package:money_tracker/models/transaction.dart';

void main() {
  test('TC-08: saldo = total pemasukan - total pengeluaran', () {
    final list = [
      TransactionModel(
          title: 'Gaji',
          type: TransactionType.income,
          category: 'Gaji',
          amount: 2000000,
          date: DateTime(2026, 11, 20)),
      TransactionModel(
          title: 'Belanja',
          type: TransactionType.expense,
          category: 'Belanja',
          amount: 250000,
          date: DateTime(2026, 11, 21)),
    ];
    final s = FinancialSummary.fromTransactions(list);
    expect(s.totalIncome, 2000000);
    expect(s.totalExpense, 250000);
    expect(s.balance, 1750000);
  });
}
