import 'package:print_bluetooth_thermal/print_bluetooth_thermal.dart';

class PrintResult {
  const PrintResult({required this.success, required this.message});

  final bool success;
  final String message;
}

class ThermalPrinter {
  const ThermalPrinter._();

  static Future<PrintResult> printBytes(
    List<int> bytes,
    String macAddress, {
    String? printerName,
  }) async {
    final mac = macAddress.trim();
    final label = printerName != null && printerName.trim().isNotEmpty
        ? printerName.trim()
        : mac;

    if (mac.isEmpty) {
      return const PrintResult(
        success: false,
        message: 'Pilih printer Bluetooth di halaman Pengaturan.',
      );
    }

    try {
      final connected = await PrintBluetoothThermal.connect(macPrinterAddress: mac);
      if (!connected) {
        return PrintResult(
          success: false,
          message:
              'Gagal menyambung ke printer $label. Pastikan printer menyala '
              'dan sudah terpair.',
        );
      }

      final success = await PrintBluetoothThermal.writeBytes(bytes);
      if (success != true) {
        return PrintResult(
          success: false,
          message: 'Gagal mengirim data ke printer $label. Coba hubungkan ulang.',
        );
      }

      return PrintResult(
        success: true,
        message: 'Struk dikirim ke printer $label.',
      );
    } catch (error) {
      return PrintResult(
        success: false,
        message: 'Gagal mencetak ke printer $label: $error',
      );
    }
  }
}
