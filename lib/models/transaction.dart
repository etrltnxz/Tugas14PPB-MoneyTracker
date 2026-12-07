class TransactionType {
  static const income = 'Income';
  static const expense = 'Expense';
}

/// Model data transaksi (PRD 6.1).
/// Dinamai TransactionModel agar tidak bentrok dengan `Transaction` milik sqflite.
class TransactionModel {
  final int? id;
  final String title;
  final String type; // 'Income' atau 'Expense'
  final String category;
  final double amount;
  final DateTime date;
  final String note;

  const TransactionModel({
    this.id,
    required this.title,
    required this.type,
    required this.category,
    required this.amount,
    required this.date,
    this.note = '',
  });

  bool get isIncome => type == TransactionType.income;

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'type': type,
        'category': category,
        'amount': amount,
        'date': date.toIso8601String(),
        'note': note,
      };

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map['id'] as int?,
      title: map['title'] as String,
      type: map['type'] as String,
      category: map['category'] as String,
      amount: (map['amount'] as num).toDouble(),
      date: DateTime.parse(map['date'] as String),
      note: (map['note'] as String?) ?? '',
    );
  }
}

/// Perhitungan ringkasan keuangan (FR-06): Saldo = Pemasukan - Pengeluaran.
extension TransactionListX on List<TransactionModel> {
  double get totalIncome =>
      where((t) => t.isIncome).fold(0.0, (sum, t) => sum + t.amount);

  double get totalExpense =>
      where((t) => !t.isIncome).fold(0.0, (sum, t) => sum + t.amount);

  double get balance => totalIncome - totalExpense;
}
