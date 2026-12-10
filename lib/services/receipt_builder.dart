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

    add(
      generator.row([
        PosColumn(text: 'Pump No.', width: 12),
        PosColumn(
          text: receipt.pumpNo,
          width: 12,
          styles: const PosStyles(align: PosAlign.right),
        ),
      ]),
    );
    add(
      generator.row([
        PosColumn(text: 'Grade', width: 12),
        PosColumn(
          text: receipt.grade,
          width: 12,
          styles: const PosStyles(align: PosAlign.right),
        ),
      ]),
    );
    add(
      generator.row([
        PosColumn(text: 'Volume', width: 12),
        PosColumn(
          text: formatVolume(receipt.volume),
          width: 12,
          styles: const PosStyles(align: PosAlign.right),
        ),
      ]),
    );
    add(
      generator.row([
        PosColumn(text: 'Unit Price', width: 12),
        PosColumn(
          text: '${receipt.unitPrice}',
          width: 12,
          styles: const PosStyles(align: PosAlign.right),
        ),
      ]),
    );
    add(
      generator.row([
        PosColumn(text: 'Amount', width: 12),
        PosColumn(
          text: '${receipt.amount}',
          width: 12,
          styles: const PosStyles(align: PosAlign.right),
        ),
      ]),
    );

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
