import 'dart:math' as math;

String nextReceiptNumber(String? previous) {
  final trimmed = (previous ?? '').trim();
  if (trimmed.isEmpty) return _format(1, 6);

  final match = RegExp(r'(\d+)$').firstMatch(trimmed);
  if (match == null) return _format(1, 6);

  final digits = match.group(1)!;
  final next = int.parse(digits) + 1;
  final width = math.max(6, digits.length);
  return _format(next, width);
}

String _format(int value, int width) => value.toString().padLeft(width, '0');
