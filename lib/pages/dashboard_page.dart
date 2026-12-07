import 'package:flutter/material.dart';
import 'package:money_tracker/models/transaction.dart';
import 'package:money_tracker/utils/app_constants.dart';
import 'package:money_tracker/utils/formatters.dart';
import 'package:money_tracker/widgets/empty_state.dart';
import 'package:money_tracker/widgets/summary_card.dart';
import 'package:money_tracker/widgets/transaction_tile.dart';

/// FR-01: saldo, total pemasukan, total pengeluaran, transaksi terbaru.
class DashboardPage extends StatelessWidget {
  final List<TransactionModel> transactions;
  final VoidCallback onSeeAll;
  final ValueChanged<TransactionModel> onEdit;
  final ValueChanged<TransactionModel> onDelete;

  const DashboardPage({
    super.key,
    required this.transactions,
    required this.onSeeAll,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final recent = transactions.take(5).toList();

    return ListView(
      padding: const EdgeInsets.only(bottom: 90),
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
          decoration: const BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Halo! 👋',
                  style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w600)),
              const Text('Kelola keuanganmu dengan lebih baik',
                  style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Saldo Saat Ini', style: TextStyle(color: Colors.white70)),
                    const SizedBox(height: 4),
                    Text(
                      formatRupiah(transactions.balance),
                      style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: SummaryCard(
                  label: 'Pemasukan',
                  amount: transactions.totalIncome,
                  icon: Icons.arrow_upward,
                  color: AppColors.income,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SummaryCard(
                  label: 'Pengeluaran',
                  amount: transactions.totalExpense,
                  icon: Icons.arrow_downward,
                  color: AppColors.expense,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Transaksi Terbaru',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              TextButton(onPressed: onSeeAll, child: const Text('Lihat Semua')),
            ],
          ),
        ),
        if (recent.isEmpty)
          const Padding(
            padding: EdgeInsets.only(top: 24),
            child: EmptyState(message: 'Belum ada transaksi.\nTekan tombol + untuk menambah.'),
          )
        else
          for (final t in recent)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TransactionTile(
                transaction: t,
                onEdit: () => onEdit(t),
                onDelete: () => onDelete(t),
              ),
            ),
      ],
    );
  }
}
