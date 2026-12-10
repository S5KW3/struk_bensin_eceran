import '../models/receipt.dart';
import 'format.dart';

String buildReceiptText(Receipt receipt, {DateTime? printedAt}) {
  final now = printedAt ?? receipt.createdAt;
  final line = '-' * 32;
  final buffer = StringBuffer()
    ..writeln(receipt.storeName)
    ..writeln(receipt.storeAddress)
    ..writeln('Tlp ${receipt.storePhone}')
    ..writeln()
    ..writeln(
      '${_two(now.day)}/${_two(now.month)}/${now.year}    '
      '${_two(now.hour)}:${_two(now.minute)}',
    )
    ..writeln('Receipt No. : ${receipt.receiptNo}')
    ..writeln(line)
    ..writeln('Pump No.    ${receipt.pumpNo}')
    ..writeln('Grade       ${receipt.grade}')
    ..writeln('Volume      ${formatVolume(receipt.volume)}')
    ..writeln('Unit Price  ${receipt.unitPrice}')
    ..writeln('Amount      ${receipt.amount}')
    ..writeln(line)
    ..writeln('Vehicle No. ${receipt.vehicleDisplay}')
    ..writeln()
    ..writeln('Terima kasih dan selamat jalan');
  return buffer.toString();
}

String _two(int value) => value.toString().padLeft(2, '0');
