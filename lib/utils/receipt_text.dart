import '../models/receipt.dart';
import 'format.dart';

String buildReceiptText(Receipt receipt, {DateTime? printedAt}) {
  final now = printedAt ?? receipt.createdAt;
  final line = '-' * 32;
  final buffer = StringBuffer();

  buffer.writeln(receipt.storeName);
  buffer.writeln(receipt.storeAddress);
  if (receipt.storePhone.trim().isNotEmpty) {
    buffer.writeln('Tlp ${receipt.storePhone}');
  }
  buffer.writeln();
  buffer.writeln(
    '${_two(now.day)}/${_two(now.month)}/${now.year}    '
    '${_two(now.hour)}:${_two(now.minute)}',
  );
  buffer.writeln('Receipt No. : ${receipt.receiptNo}');
  buffer.writeln(line);
  buffer.writeln('Pump No.    ${receipt.pumpNo}');
  buffer.writeln('Grade       ${receipt.grade}');
  buffer.writeln('Volume      ${formatVolume(receipt.volume)}');
  buffer.writeln('Unit Price  ${receipt.unitPrice}');
  buffer.writeln('Amount      ${receipt.amount}');
  buffer.writeln(line);
  buffer.writeln('Vehicle No. ${receipt.vehicleDisplay}');
  buffer.writeln();
  buffer.writeln('Terima kasih dan selamat jalan');

  return buffer.toString();
}

String _two(int value) => value.toString().padLeft(2, '0');
