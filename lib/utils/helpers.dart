import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/transaction.dart';

class AppColors {
  static const primary = Color(0xFF2563EB);
  static const income = Color(0xFF16A34A);
  static const expense = Color(0xFFEF4444);
  static const background = Color(0xFFF8FAFC);
}

class AppCategories {
  static const income = ['Gaji', 'Uang Saku', 'Freelance', 'Hadiah', 'Lainnya'];
  static const expense = [
    'Makan',
    'Belanja',
    'Transport',
    'Tagihan',
    'Hiburan',
    'Pendidikan',
    'Lainnya',
  ];

  static List<String> byType(String type) =>
      type == TransactionType.income ? income : expense;
}

final _rupiah =
    NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

String formatRupiah(double value) => _rupiah.format(value);

String formatDate(DateTime date) =>
    DateFormat('dd MMM yyyy', 'id_ID').format(date);
