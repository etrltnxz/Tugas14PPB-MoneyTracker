import 'package:flutter/material.dart';
import 'package:money_tracker/models/transaction.dart';
import 'package:money_tracker/pages/add_transaction_page.dart';
import 'package:money_tracker/pages/dashboard_page.dart';
import 'package:money_tracker/pages/summary_page.dart';
import 'package:money_tracker/pages/transaction_list_page.dart';
import 'package:money_tracker/repositories/transaction_repository.dart';
import 'package:money_tracker/utils/app_constants.dart';

/// Halaman induk: memuat data, mengelola state, dan navigasi bawah.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _repo = TransactionRepository();
  List<TransactionModel> _transactions = [];
  bool _loading = true;
  int _index = 0;

  static const _titles = ['Money Tracker', 'Daftar Transaksi', 'Ringkasan Keuangan'];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final data = await _repo.getAll();
    if (!mounted) return;
    setState(() {
      _transactions = data;
      _loading = false;
    });
  }

  /// Buka form tambah (t == null) atau edit (t != null).
  Future<void> _openForm([TransactionModel? t]) async {
    final saved = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => AddTransactionPage(transaction: t)),
    );
    if (saved == true) await _load();
  }

  Future<void> _confirmDelete(TransactionModel t) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.delete_outline, color: AppColors.expense, size: 32),
        title: const Text('Hapus Transaksi?'),
        content: Text('Yakin ingin menghapus "${t.title}"?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Batal')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.expense),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await _repo.delete(t.id!);
    await _load();
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Transaksi dihapus')));
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      DashboardPage(
        transactions: _transactions,
        onSeeAll: () => setState(() => _index = 1),
        onEdit: _openForm,
        onDelete: _confirmDelete,
      ),
      TransactionListPage(
        transactions: _transactions,
        onEdit: _openForm,
        onDelete: _confirmDelete,
      ),
      SummaryPage(transactions: _transactions),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(_titles[_index])),
      body: _loading ? const Center(child: CircularProgressIndicator()) : pages[_index],
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openForm(),
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Beranda'),
          NavigationDestination(icon: Icon(Icons.list_alt_outlined), selectedIcon: Icon(Icons.list_alt), label: 'Transaksi'),
          NavigationDestination(icon: Icon(Icons.bar_chart_outlined), selectedIcon: Icon(Icons.bar_chart), label: 'Ringkasan'),
        ],
      ),
    );
  }
}
