import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/knowledge_base/presentation/screens/ai_chat_screen.dart';
import '../../features/knowledge_base/presentation/screens/ai_search_screen.dart';
import '../../features/knowledge_base/presentation/screens/document_detail_screen.dart';
import '../../features/knowledge_base/presentation/screens/knowledge_base_screen.dart';
import '../../features/machines/presentation/screens/breakdown_screen.dart';
import '../../features/machines/presentation/screens/dashboard_screen.dart';
import '../../features/machines/presentation/screens/machine_detail_screen.dart';
import '../../features/machines/presentation/screens/machine_form_screen.dart';
import '../../features/machines/presentation/screens/machine_list_screen.dart';
import '../../features/machines/presentation/screens/maintenance_screen.dart';
import '../../features/machines/presentation/screens/notifications_screen.dart';
import '../../features/machines/presentation/screens/reports_screen.dart';
import '../../features/machines/presentation/screens/settings_screen.dart';
import '../../features/machines/presentation/screens/spare_parts_screen.dart';
import '../../features/machines/presentation/screens/vendor_screen.dart';
import '../../features/machines/presentation/screens/users_screen.dart';

/// Application route configuration using GoRouter.
final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    // ── Dashboard ──────────────────────────────────────────────────
    GoRoute(
      path: '/',
      name: 'dashboard',
      builder: (context, state) => const DashboardScreen(),
    ),

    // ── Machine list ───────────────────────────────────────────────
    GoRoute(
      path: '/machines',
      name: 'machines',
      builder: (context, state) => const MachineListScreen(),
    ),

    // ── Maintenance ────────────────────────────────────────────────
    GoRoute(
      path: '/maintenance',
      name: 'maintenance',
      builder: (context, state) => const MaintenanceScreen(),
    ),

    // ── Breakdown ──────────────────────────────────────────────────
    GoRoute(
      path: '/breakdown',
      name: 'breakdown',
      builder: (context, state) => const BreakdownScreen(),
    ),

    // ── Spare Parts ────────────────────────────────────────────────
    GoRoute(
      path: '/spare-parts',
      name: 'spare-parts',
      builder: (context, state) => const SparePartsScreen(),
    ),

    // ── Vendors ───────────────────────────────────────────────────
    GoRoute(
      path: '/vendors',
      name: 'vendors',
      builder: (context, state) => const VendorScreen(),
    ),

    // ── Reports ────────────────────────────────────────────────────
    GoRoute(
      path: '/reports',
      name: 'reports',
      builder: (context, state) => const ReportsScreen(),
    ),

    // ── AI Knowledge Base ──────────────────────────────────────────
    GoRoute(
      path: '/knowledge',
      name: 'knowledge',
      builder: (context, state) => const KnowledgeBaseScreen(),
    ),
    GoRoute(
      path: '/knowledge/documents/:id',
      name: 'knowledge-document-detail',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return DocumentDetailScreen(documentId: id);
      },
    ),
    GoRoute(
      path: '/knowledge/search',
      name: 'knowledge-search',
      builder: (context, state) => const AISearchScreen(),
    ),
    GoRoute(
      path: '/knowledge/chat',
      name: 'knowledge-chat',
      builder: (context, state) => const AIChatScreen(),
    ),

    // ── Notifications ──────────────────────────────────────────────
    GoRoute(
      path: '/notifications',
      name: 'notifications',
      builder: (context, state) => const NotificationsScreen(),
    ),

    // ── Users ──────────────────────────────────────────────────────
    GoRoute(
      path: '/users',
      name: 'users',
      builder: (context, state) => const UsersScreen(),
    ),

    // ── Settings ───────────────────────────────────────────────────
    GoRoute(
      path: '/settings',
      name: 'settings',
      builder: (context, state) => const SettingsScreen(),
    ),

    // ── Machine detail ─────────────────────────────────────────────
    GoRoute(
      path: '/machines/:id',
      name: 'machine-detail',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return MachineDetailScreen(machineId: id);
      },
    ),

    // ── Add new machine ────────────────────────────────────────────
    GoRoute(
      path: '/machines-new',
      name: 'machine-new',
      builder: (context, state) => const MachineFormScreen(),
    ),

    // ── Edit machine ───────────────────────────────────────────────
    GoRoute(
      path: '/machines/:id/edit',
      name: 'machine-edit',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return MachineFormScreen(machineId: id);
      },
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    body: Center(
      child: Text(
        '404 — Page not found',
        style: Theme.of(context).textTheme.headlineMedium,
      ),
    ),
  ),
);
