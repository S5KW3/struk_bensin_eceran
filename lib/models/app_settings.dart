class AppSettings {
  const AppSettings({
    this.storeName = 'SPBU MINI 47-42100',
    this.storeAddress = 'Jl. Ahmad Yani km 3\nBalaraja',
    this.storePhone = '083190009000',
    this.printerIp = '',
    this.printerPort = 9100,
  });

  final String storeName;
  final String storeAddress;
  final String storePhone;
  final String printerIp;
  final int printerPort;

  factory AppSettings.fromMap(Map<String, String> map) {
    return AppSettings(
      storeName: map['store_name'] ?? '',
      storeAddress: map['store_address'] ?? '',
      storePhone: map['store_phone'] ?? '',
      printerIp: map['printer_ip'] ?? '',
      printerPort: int.tryParse(map['printer_port'] ?? '') ?? 9100,
    );
  }

  AppSettings copyWith({
    String? storeName,
    String? storeAddress,
    String? storePhone,
    String? printerIp,
    int? printerPort,
  }) {
    return AppSettings(
      storeName: storeName ?? this.storeName,
      storeAddress: storeAddress ?? this.storeAddress,
      storePhone: storePhone ?? this.storePhone,
      printerIp: printerIp ?? this.printerIp,
      printerPort: printerPort ?? this.printerPort,
    );
  }

  Map<String, String> toMap() {
    return {
      'store_name': storeName,
      'store_address': storeAddress,
      'store_phone': storePhone,
      'printer_ip': printerIp,
      'printer_port': printerPort.toString(),
    };
  }
}
