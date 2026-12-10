import 'package:esc_pos_utils_plus/esc_pos_utils_plus.dart';

import '../models/receipt.dart';
import '../utils/format.dart';

class ReceiptBuilder {
  const ReceiptBuilder._();

  static Future<List<int>> build(Receipt receipt, {DateTime? printedAt}) async {
    final profile = await CapabilityProfile.load();
    final generator = Generator(PaperSize.mm80, profile);
    final bytes = <int>[];

    void add(List<int> data) => bytes.addAll(data);

    final now = printedAt ?? receipt.createdAt;

    _addCentered(
      bytes,
      generator,
      receipt.storeName,
      bold: true,
      size: PosTextSize.size2,
    );
    _addCentered(bytes, generator, receipt.storeAddress);
    if (receipt.storePhone.trim().isNotEmpty) {
      _addCentered(bytes, generator, 'Tlp ${receipt.storePhone}');
    }
    add(generator.text(''));
    add(
      generator.text(
        '${_twoDigit(now.day)}/${_twoDigit(now.month)}/${now.year}    '
        '${_twoDigit(now.hour)}:${_twoDigit(now.minute)}',
        styles: const PosStyles(align: PosAlign.center),
      ),
    );
    add(generator.text('Receipt No. : ${receipt.receiptNo}'));
    add(generator.text('-' * 32));

    add(_row(generator, 'Pump No.', receipt.pumpNo));
    add(_row(generator, 'Grade', receipt.grade));
    add(_row(generator, 'Volume', formatVolume(receipt.volume)));
    add(_row(generator, 'Unit Price', '${receipt.unitPrice}'));
    add(_row(generator, 'Amount', '${receipt.amount}'));

    add(generator.text('-' * 32));
    add(generator.text('Vehicle No. ${receipt.vehicleDisplay}'));
    add(generator.text(''));
    add(
      generator.text(
        'Terima kasih dan selamat jalan',
        styles: const PosStyles(align: PosAlign.center),
      ),
    );
    add(generator.cut());

    return bytes;
  }

  static List<int> _row(Generator generator, String label, String value) {
    return generator.row([
      PosColumn(text: label, width: 12),
      PosColumn(text: value, width: 20),
    ]);
  }

  static void _addCentered(
    List<int> bytes,
    Generator generator,
    String text, {
    bool bold = false,
    PosTextSize size = PosTextSize.size1,
  }) {
    for (final line in text.split('\n')) {
      bytes.addAll(
        generator.text(
          line,
          styles: PosStyles(
            align: PosAlign.center,
            bold: bold,
            height: size,
            width: size,
          ),
        ),
      );
    }
  }

  static String _twoDigit(int value) => value.toString().padLeft(2, '0');
}
