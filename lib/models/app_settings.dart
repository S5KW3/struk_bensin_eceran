class AppSettings {
  const AppSettings({
    this.storeName = 'SPBU MINI 47-42100',
    this.storeAddress = 'Jl. Ahmad Yani km 3\nBalaraja',
    this.storePhone = '083190009000',
    this.printerMac = '',
    this.printerName = '',
  });

  final String storeName;
  final String storeAddress;
  final String storePhone;
  final String printerMac;
  final String printerName;

  factory AppSettings.fromMap(Map<String, String> map) {
    return AppSettings(
      storeName: map['store_name'] ?? '',
      storeAddress: map['store_address'] ?? '',
      storePhone: map['store_phone'] ?? '',
      printerMac: map['printer_mac'] ?? '',
      printerName: map['printer_name'] ?? '',
    );
  }

  AppSettings copyWith({
    String? storeName,
    String? storeAddress,
    String? storePhone,
    String? printerMac,
    String? printerName,
  }) {
    return AppSettings(
      storeName: storeName ?? this.storeName,
      storeAddress: storeAddress ?? this.storeAddress,
      storePhone: storePhone ?? this.storePhone,
      printerMac: printerMac ?? this.printerMac,
      printerName: printerName ?? this.printerName,
    );
  }

  Map<String, String> toMap() {
    return {
      'store_name': storeName,
      'store_address': storeAddress,
      'store_phone': storePhone,
      'printer_mac': printerMac,
      'printer_name': printerName,
    };
  }
}
