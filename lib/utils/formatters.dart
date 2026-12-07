import 'package:intl/intl.dart';

final NumberFormat _rupiah =
    NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
final DateFormat _dateFormat = DateFormat('dd MMM yyyy', 'id_ID');

String formatRupiah(double value) => _rupiah.format(value);
String formatDate(DateTime date) => _dateFormat.format(date);
