import 'package:flutter/material.dart';
import 'package:money_tracker/models/transaction.dart';
import 'package:money_tracker/utils/app_constants.dart';
import 'package:money_tracker/utils/formatters.dart';
import 'package:money_tracker/widgets/summary_card.dart';

/// FR-06 / PRD 5.5: total pemasukan, pengeluaran, saldo akhir, ringkasan per kategori.
class SummaryPage extends StatelessWidget {
  final List<TransactionModel> transactions;

  const SummaryPage({super.key, required this.transactions});

  List<MapEntry<String, double>> _byCategory(bool income) {
    final map = <String, double>{};
    for (final t in transactions.where((t) => t.isIncome == income)) {
      map[t.category] = (map[t.category] ?? 0) + t.amount;
    }
    return map.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Saldo Akhir', style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 4),
              Text(
                formatRupiah(transactions.balance),
                style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: SummaryCard(
                label: 'Total Pemasukan',
                amount: transactions.totalIncome,
                icon: Icons.arrow_upward,
                color: AppColors.income,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: SummaryCard(
                label: 'Total Pengeluaran',
                amount: transactions.totalExpense,
                icon: Icons.arrow_downward,
                color: AppColors.expense,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _CategoryBreakdown(
          title: 'Pengeluaran per Kategori',
          entries: _byCategory(false),
          total: transactions.totalExpense,
          color: AppColors.expense,
        ),
        const SizedBox(height: 12),
        _CategoryBreakdown(
          title: 'Pemasukan per Kategori',
          entries: _byCategory(true),
          total: transactions.totalIncome,
          color: AppColors.income,
        ),
      ],
    );
  }
}

class _CategoryBreakdown extends StatelessWidget {
  final String title;
  final List<MapEntry<String, double>> entries;
  final double total;
  final Color color;

  const _CategoryBreakdown({
    required this.title,
    required this.entries,
    required this.total,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          if (entries.isEmpty)
            const Text('Belum ada data.', style: TextStyle(color: Colors.black45))
          else
            for (final e in entries)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(e.key),
                        Text('${formatRupiah(e.value)} (${(e.value / total * 100).round()}%)'),
                      ],
                    ),
                    const SizedBox(height: 6),
                    LinearProgressIndicator(
                      value: e.value / total,
                      minHeight: 8,
                      color: color,
                      backgroundColor: color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ],
                ),
              ),
        ],
      ),
    );
  }
}
