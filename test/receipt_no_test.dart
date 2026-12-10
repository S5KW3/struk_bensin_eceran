import 'package:flutter_test/flutter_test.dart';
import 'package:struk_bensin_eceran/utils/receipt_no.dart';

void main() {
  group('nextReceiptNumber', () {
    test('menghasilkan nomor pertama', () {
      expect(nextReceiptNumber(null), '000001');
      expect(nextReceiptNumber(''), '000001');
    });

    test('menambah nomor urut terakhir', () {
      expect(nextReceiptNumber('020123'), '020124');
      expect(nextReceiptNumber('000001'), '000002');
    });

    test('menjaga lebar digit dan memakai lebar minimal 6', () {
      expect(nextReceiptNumber('ABC'), '000001');
      expect(nextReceiptNumber('999999'), '1000000');
      expect(nextReceiptNumber('42'), '000043');
    });
  });
}
