import 'package:flutter/foundation.dart';

/// API base URL and endpoint constants for CastCare V2.
class ApiConstants {
  ApiConstants._();

  /// API base URL — configurable via build-time dart-define.
  static const String _envBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: '',
  );

  static String get baseUrl => _envBaseUrl.isNotEmpty
      ? _envBaseUrl
      : (kIsWeb
          ? 'http://127.0.0.1:8000/api/v1/'
          : 'http://10.0.2.2:8000/api/v1/');

  // ── Machine endpoints ────────────────────────────────────────────
  static const String machines = 'machines';
  static String machineById(String id) => 'machines/$id';
  static String machineDocuments(String id) => 'machines/$id/documents';
  static const String uploadImage = 'machines/upload-image';

  // ── Maintenance endpoints ────────────────────────────────────────
  static const String maintenance = 'maintenance';
  static String maintenanceById(String id) => 'maintenance/$id';
  static const String maintenanceStats = 'maintenance/stats';

  // ── Spare Parts endpoints ────────────────────────────────────────
  static const String spareParts = 'spare-parts';
  static String sparePartById(String id) => 'spare-parts/$id';

  // ── Vendor endpoints ─────────────────────────────────────────────
  static const String vendors = 'vendors';
  static String vendorById(String id) => 'vendors/$id';

  // ── Industrial Search endpoints ──────────────────────────────────
  static const String universalSearch = 'search/universal';

  // ── Knowledge Base endpoints ─────────────────────────────────────
  static const String knowledgeUpload = 'knowledge/upload';
  static const String knowledgeDocuments = 'knowledge/documents';
  static String knowledgeDocumentById(String id) => 'knowledge/documents/$id';
  static const String knowledgeStats = 'knowledge/stats';
  static const String knowledgeSearch = 'knowledge/search';
  static const String knowledgeChat = 'knowledge/chat';
}
