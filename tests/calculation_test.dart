import 'package:flutter_test/flutter_test.dart';
import 'package:struk_bensin_eceran/utils/format.dart';

void main() {
  group('calculateVolume', () {
    test('menghitung volume dari nominal dan harga per liter', () {
      expect(calculateVolume(amount: 200000, unitPrice: 13000), 15.38);
    });

    test('membulatkan dua desimal', () {
      expect(calculateVolume(amount: 10000, unitPrice: 3000), 3.33);
    });

    test('mengembalikan nol bila harga atau nominal tidak valid', () {
      expect(calculateVolume(amount: 10000, unitPrice: 0), 0);
      expect(calculateVolume(amount: 0, unitPrice: 1000), 0);
    });
  });
}
