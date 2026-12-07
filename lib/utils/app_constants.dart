import 'package:flutter/material.dart';
import 'package:money_tracker/models/transaction.dart';

class AppColors {
  static const primary = Color(0xFF2563EB);
  static const secondary = Color(0xFF06B6D4);
  static const income = Color(0xFF22C55E);
  static const expense = Color(0xFFEF4444);
  static const background = Color(0xFFF8FAFC);
}

class AppCategories {
  static const income = ['Gaji', 'Freelance', 'Bonus', 'Lainnya'];
  static const expense = ['Makan', 'Belanja', 'Transport', 'Hiburan', 'Tagihan', 'Lainnya'];

  static List<String> forType(String type) =>
      type == TransactionType.income ? income : expense;
}
