import 'package:intl/intl.dart';

/// Date formatting utilities for consistent display across the app.
class AppDateUtils {
  AppDateUtils._();

  static final DateFormat _displayFormat = DateFormat('dd MMM yyyy');
  static final DateFormat _apiFormat = DateFormat('yyyy-MM-dd');

  /// Format a [DateTime] for display: "03 Aug 2026"
  static String formatDisplay(DateTime? date) {
    if (date == null) return '—';
    return _displayFormat.format(date);
  }

  /// Format a [DateTime] for API payloads: "2026-08-03"
  static String formatApi(DateTime date) {
    return _apiFormat.format(date);
  }

  /// Parse an ISO date string, returning null on failure.
  static DateTime? tryParse(String? value) {
    if (value == null || value.isEmpty) return null;
    return DateTime.tryParse(value);
  }

  /// Human-readable "X days ago / in X days" relative to now.
  static String relativeToNow(DateTime? date) {
    if (date == null) return '—';
    final diff = date.difference(DateTime.now());
    final days = diff.inDays;

    if (days == 0) return 'Today';
    if (days == 1) return 'Tomorrow';
    if (days == -1) return 'Yesterday';
    if (days > 0) return 'In $days days';
    return '${days.abs()} days ago';
  }
}
