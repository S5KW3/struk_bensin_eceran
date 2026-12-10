import 'package:flutter_test/flutter_test.dart';
import 'package:struk_bensin_eceran/services/receipt_builder.dart';

void main() {
  group('tata letak struk 58 mm', () {
    test('total grid kolom sesuai 12 dan lebar struk 32', () {
      expect(receiptWidth, 32);
      expect(labelColumnWidth + valueColumnWidth, 12);
    });

    test('wrapReceiptLine memotong teks lebih dari 32 karakter', () {
      final lines = wrapReceiptLine('x' * 40);

      expect(lines, hasLength(2));
      expect(lines.first.length, 32);
      expect(lines.last.length, 8);
    });

    test('wrapReceiptLine mempertahankan baris kosong', () {
      expect(wrapReceiptLine('abc\n\ndef'), ['abc', '', 'def']);
    });

    test('fitReceiptColumn memotong nilai kolom', () {
      expect(fitReceiptColumn('x' * 25, 20).length, 20);
      expect(fitReceiptColumn('abc', 20), 'abc');
      expect(fitReceiptColumn('x' * 25, 18).length, 18);
    });
  });
}