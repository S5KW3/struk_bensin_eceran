import 'package:esc_pos_utils_plus/esc_pos_utils_plus.dart';

import '../models/receipt.dart';
import '../utils/format.dart';

const int receiptWidth = 32;
// esc_pos_utils_plus memakai grid 12 kolom; 5 + 7 = 12.
// Pada kertas 58 mm (32 karakter), 5/12 ≈ 13 dan 7/12 ≈ 19 karakter.
const int labelColumnWidth = 5;
const int valueColumnWidth = 7;

class ReceiptBuilder {
  const ReceiptBuilder._();

  static Future<List<int>> build(Receipt receipt, {DateTime? printedAt}) async {
    final profile = await CapabilityProfile.load();
    final generator = Generator(PaperSize.mm58, profile);
    final bytes = <int>[];

    void add(List<int> data) => bytes.addAll(data);

    final now = printedAt ?? receipt.createdAt;

    _addCentered(bytes, generator, receipt.storeName, bold: true);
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
    _addWrapped(bytes, generator, 'Receipt No. : ${receipt.receiptNo}');
    add(generator.text('-' * receiptWidth));

    add(_row(generator, 'Pump No.', receipt.pumpNo));
    add(_row(generator, 'Grade', receipt.grade));
    add(_row(generator, 'Volume', formatVolume(receipt.volume)));
    add(_row(generator, 'Unit Price', '${receipt.unitPrice}'));
    add(_row(generator, 'Amount', '${receipt.amount}'));

    add(generator.text('-' * receiptWidth));
    _addWrapped(
      bytes,
      generator,
      'Vehicle No. ${receipt.vehicleDisplay}',
    );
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
      PosColumn(
        text: fitReceiptColumn(label, labelColumnWidth),
        width: labelColumnWidth,
      ),
      PosColumn(
        text: fitReceiptColumn(value, 18),
        width: valueColumnWidth,
      ),
    ]);
  }

  static void _addCentered(
    List<int> bytes,
    Generator generator,
    String text, {
    bool bold = false,
  }) {
    for (final line in wrapReceiptLine(text)) {
      bytes.addAll(
        generator.text(
          line,
          styles: PosStyles(align: PosAlign.center, bold: bold),
        ),
      );
    }
  }

  static void _addWrapped(
    List<int> bytes,
    Generator generator,
    String text, {
    PosAlign align = PosAlign.left,
    bool bold = false,
  }) {
    for (final line in wrapReceiptLine(text)) {
      bytes.addAll(
        generator.text(
          line,
          styles: PosStyles(align: align, bold: bold),
        ),
      );
    }
  }

  static String _twoDigit(int value) => value.toString().padLeft(2, '0');
}

List<String> wrapReceiptLine(String text, {int maxChars = receiptWidth}) {
  if (maxChars <= 0) return [text];

  final lines = <String>[];
  for (final paragraph in text.split('\n')) {
    if (paragraph.isEmpty) {
      lines.add('');
      continue;
    }

    final buffer = StringBuffer();
    var count = 0;
    for (final rune in paragraph.runes) {
      if (count == maxChars) {
        lines.add(buffer.toString());
        buffer.clear();
        count = 0;
      }
      buffer.writeCharCode(rune);
      count++;
    }
    lines.add(buffer.toString());
  }
  return lines;
}

String fitReceiptColumn(String text, int maxChars) {
  if (maxChars <= 0) return '';
  if (text.runes.length <= maxChars) return text;

  final buffer = StringBuffer();
  var count = 0;
  for (final rune in text.runes) {
    if (count == maxChars) break;
    buffer.writeCharCode(rune);
    count++;
  }
  return buffer.toString();
}
