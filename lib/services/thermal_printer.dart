import 'dart:async';
import 'dart:io';

class PrintResult {
  const PrintResult({required this.success, required this.message});

  final bool success;
  final String message;
}

class ThermalPrinter {
  const ThermalPrinter._();

  static Future<PrintResult> printBytes(
    List<int> bytes,
    String host,
    int port,
  ) async {
    final address = host.trim();
    if (address.isEmpty) {
      return const PrintResult(
        success: false,
        message: 'IP printer belum diisi di pengaturan.',
      );
    }

    final portNumber = port > 0 ? port : 9100;
    Socket? socket;

    try {
      socket = await Socket.connect(
        address,
        portNumber,
        timeout: const Duration(seconds: 5),
      );
      socket.add(bytes);
      await socket.flush();
      await socket.close();
      await socket.done;
      return PrintResult(
        success: true,
        message: 'Struk dikirim ke printer $address:$portNumber.',
      );
    } on SocketException catch (error) {
      return PrintResult(
        success: false,
        message: 'Tidak bisa terhubung ke printer: ${error.message}',
      );
    } on TimeoutException catch (error) {
      return PrintResult(
        success: false,
        message: 'Koneksi printer timeout: ${error.message}',
      );
    } catch (error) {
      return PrintResult(success: false, message: 'Gagal mencetak: $error');
    } finally {
      socket?.destroy();
    }
  }
}
