import 'package:flutter/material.dart';

/// CastCare PlantCore Design System Color Tokens.
class AppColors {
  AppColors._();

  // ── Primary Colors ────────────────────────────────────────────────
  static const Color primary = Color(0xFF1565C0);       // Engineering Blue #1565C0
  static const Color primaryDark = Color(0xFF0D47A1);   // Dark Blue #0D47A1 (Sidebar)
  static const Color primaryLight = Color(0xFF42A5F5);  // Light Blue #42A5F5
  static const Color onPrimary = Color(0xFFFFFFFF);

  // ── Secondary Colors ──────────────────────────────────────────────
  static const Color steelGray = Color(0xFF546E7A);     // Steel Gray #546E7A
  static const Color slateGray = Color(0xFF37474F);     // Slate Gray #37474F
  static const Color lightGray = Color(0xFFECEFF1);     // Light Gray #ECEFF1

  // ── Surface / Background ─────────────────────────────────────────
  static const Color background = Color(0xFFF5F7FA);    // Main #F5F7FA
  static const Color backgroundDark = Color(0xFF121212);// Dark Mode #121212
  static const Color cardSurface = Color(0xFFFFFFFF);   // Cards #FFFFFF
  static const Color cardSurfaceDark = Color(0xFF1E1E1E);// Dark Mode Cards #1E1E1E
  static const Color divider = Color(0xFFCFD8DC);       // Dividers #CFD8DC
  static const Color dividerDark = Color(0xFF2D3748);

  // ── Status Colors ─────────────────────────────────────────────────
  static const Color statusHealthy = Color(0xFF2E7D32); // Healthy #2E7D32
  static const Color statusWarning = Color(0xFFF9A825); // Warning #F9A825
  static const Color statusCritical = Color(0xFFD32F2F);// Critical #D32F2F
  static const Color statusInfo = Color(0xFF1565C0);    // Info #1565C0
  static const Color statusMaintenance = Color(0xFFEF6C00); // Maintenance #EF6C00
  static const Color statusOffline = Color(0xFF616161); // Offline #616161

  // ── Legacy Aliases ────────────────────────────────────────────────
  static const Color backgroundLight = Color(0xFFF5F7FA);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF1E293B);
  static const Color textSecondary = Color(0xFF546E7A);
  static const Color textTertiary = Color(0xFF78909C);
  static const Color accent = Color(0xFF1565C0);
  static const Color error = Color(0xFFD32F2F);
  static const Color errorLight = Color(0xFFFFEBEE);
  static const Color warning = Color(0xFFF9A825);
  static const Color warningLight = Color(0xFFFFF8E1);
  static const Color statusOperational = Color(0xFF2E7D32);

  // ── Theme-aware Adaptive Text Colors ──────────────────────────────
  static Color titleColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFFF8FAFC)
        : const Color(0xFF1E293B);
  }

  static Color subtitleColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF94A3B8)
        : const Color(0xFF546E7A);
  }

  static Color cardBg(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? cardSurfaceDark
        : cardSurface;
  }
}
