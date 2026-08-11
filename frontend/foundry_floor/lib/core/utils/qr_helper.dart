import 'dart:convert';

/// Helper utility for parsing and generating CastCare Machine QR payloads.
class QRHelper {
  QRHelper._();

  /// Creates a standard JSON payload string for a machine QR code.
  static String generateMachineQRPayload({
    required String id,
    required String machineId,
    required String name,
  }) {
    final Map<String, dynamic> data = {
      'type': 'castcare_machine',
      'id': id,
      'machine_id': machineId,
      'name': name,
    };
    return jsonEncode(data);
  }

  /// Parses scanned QR code content string and returns machine ID if valid.
  static String? parseMachineIDFromQR(String rawCode) {
    if (rawCode.isEmpty) return null;

    try {
      if (rawCode.startsWith('{') && rawCode.endsWith('}')) {
        final Map<String, dynamic> data = jsonDecode(rawCode);
        if (data['type'] == 'castcare_machine') {
          return data['id']?.toString() ?? data['machine_id']?.toString();
        }
      }
    } catch (_) {}

    // Fallback: If raw code is direct UUID or Machine ID string like "CT07" or "MAC-101"
    final clean = rawCode.trim();
    if (clean.isNotEmpty) {
      return clean;
    }
    return null;
  }
}
