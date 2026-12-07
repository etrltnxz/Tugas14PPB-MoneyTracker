import 'package:flutter/material.dart';
import 'package:money_tracker/models/transaction.dart';
import 'package:money_tracker/widgets/empty_state.dart';
import 'package:money_tracker/widgets/transaction_tile.dart';

/// FR-03: daftar seluruh transaksi (ListView.builder) + filter jenis.
class TransactionListPage extends StatefulWidget {
  final List<TransactionModel> transactions;
  final ValueChanged<TransactionModel> onEdit;
  final ValueChanged<TransactionModel> onDelete;

  const TransactionListPage({
    super.key,
    required this.transactions,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  State<TransactionListPage> createState() => _TransactionListPageState();
}

class _TransactionListPageState extends State<TransactionListPage> {
  static const _filters = ['Semua', 'Pemasukan', 'Pengeluaran'];
  String _filter = 'Semua';

  @override
  Widget build(BuildContext context) {
    final filtered = widget.transactions.where((t) {
      if (_filter == 'Pemasukan') return t.isIncome;
      if (_filter == 'Pengeluaran') return !t.isIncome;
      return true;
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              for (final f in _filters)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(f),
                    selected: _filter == f,
                    onSelected: (_) => setState(() => _filter = f),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: filtered.isEmpty
              ? const EmptyState(message: 'Tidak ada transaksi.')
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 90),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final t = filtered[index];
                    return TransactionTile(
                      transaction: t,
                      onEdit: () => widget.onEdit(t),
                      onDelete: () => widget.onDelete(t),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
