import 'package:intl/intl.dart';

double calculateVolume({required int amount, required int unitPrice}) {
  if (amount <= 0 || unitPrice <= 0) return 0;
  return double.parse((amount / unitPrice).toStringAsFixed(2));
}

String formatVolume(double volume) {
  return volume.toStringAsFixed(2).replaceAll('.', ',');
}

String formatRupiah(int value) {
  return NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp',
    decimalDigits: 0,
  ).format(value);
}
