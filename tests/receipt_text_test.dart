import 'package:flutter_test/flutter_test.dart';
import 'package:struk_bensin_eceran/models/receipt.dart';
import 'package:struk_bensin_eceran/utils/receipt_text.dart';

Receipt _receipt({String vehicleNo = ''}) {
  return Receipt(
    receiptNo: '020123',
    storeName: 'SPBU MINI 47-42100',
    storeAddress: 'Jl. Ahmad Yani km 3\nBalaraja',
    storePhone: '083190009000',
    createdAt: DateTime(2026, 12, 10, 9, 30),
    pumpNo: '01',
    grade: 'PERTALITE',
    volume: 15.38,
    unitPrice: 13000,
    amount: 200000,
    vehicleNo: vehicleNo,
  );
}

void main() {
  test('membuat teks struk sesuai format', () {
    final text = buildReceiptText(_receipt());

    expect(text, contains('SPBU MINI 47-42100'));
    expect(text, contains('Jl. Ahmad Yani km 3'));
    expect(text, contains('Balaraja'));
    expect(text, contains('Tlp 083190009000'));
    expect(text, contains('10/12/2026    09:30'));
    expect(text, contains('Receipt No. : 020123'));
    expect(text, contains('Pump No.    01'));
    expect(text, contains('Grade       PERTALITE'));
    expect(text, contains('Volume      15,38'));
    expect(text, contains('Unit Price  13000'));
    expect(text, contains('Amount      200000'));
    expect(text, contains('Vehicle No. Not Entered'));
    expect(text, contains('Terima kasih dan selamat jalan'));
  });

  test('menampilkan vehicle no bila diisi', () {
    final text = buildReceiptText(_receipt(vehicleNo: 'B 1234 XY'));
    expect(text, contains('Vehicle No. B 1234 XY'));
  });
}
