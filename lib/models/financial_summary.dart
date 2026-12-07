import 'transaction.dart';

class FinancialSummary {
  final double totalIncome;
  final double totalExpense;
  final Map<String, double> incomeByCategory;
  final Map<String, double> expenseByCategory;

  const FinancialSummary({
    required this.totalIncome,
    required this.totalExpense,
    required this.incomeByCategory,
    required this.expenseByCategory,
  });

  /// Saldo = Total Pemasukan - Total Pengeluaran
  double get balance => totalIncome - totalExpense;

  factory FinancialSummary.fromTransactions(List<TransactionModel> list) {
    double income = 0;
    double expense = 0;
    final incomeCat = <String, double>{};
    final expenseCat = <String, double>{};

    for (final t in list) {
      if (t.isIncome) {
        income += t.amount;
        incomeCat[t.category] = (incomeCat[t.category] ?? 0) + t.amount;
      } else {
        expense += t.amount;
        expenseCat[t.category] = (expenseCat[t.category] ?? 0) + t.amount;
      }
    }
    return FinancialSummary(
      totalIncome: income,
      totalExpense: expense,
      incomeByCategory: incomeCat,
      expenseByCategory: expenseCat,
    );
  }
}
