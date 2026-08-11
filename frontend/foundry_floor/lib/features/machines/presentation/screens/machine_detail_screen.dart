import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../knowledge_base/presentation/view_models/kb_view_model.dart';
import '../../data/models/machine_model.dart';
import '../view_models/machine_detail_view_model.dart';
import '../view_models/machine_list_view_model.dart';
import '../view_models/maintenance_view_model.dart';
import '../view_models/spare_parts_view_model.dart';
import '../widgets/side_navigation_drawer.dart';

/// Machine Details Screen with Tabbed Digital Profile (Specs, Linked Docs, Maintenance Logs, Spare Parts).
class MachineDetailScreen extends ConsumerStatefulWidget {
  const MachineDetailScreen({super.key, required this.machineId});

  final String machineId;

  @override
  ConsumerState<MachineDetailScreen> createState() => _MachineDetailScreenState();
}

class _MachineDetailScreenState extends ConsumerState<MachineDetailScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final machineAsync = ref.watch(machineDetailProvider(widget.machineId));
    final isDesktop = MediaQuery.of(context).size.width >= 900;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Row(
        children: [
          if (isDesktop)
            const SideNavigationDrawer(currentRoute: '/machines'),
          Expanded(
            child: Column(
              children: [
                // Top App Bar
                _topAppBar(context),

                // Body Content
                Expanded(
                  child: machineAsync.when(
                    data: (machine) => _buildContent(context, machine),
                    loading: () => const Center(
                      child: CircularProgressIndicator(color: AppColors.primary),
                    ),
                    error: (e, _) => Center(
                      child: Text('Error loading machine: $e', style: const TextStyle(color: AppColors.statusCritical)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _topAppBar(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: const BoxDecoration(
        color: AppColors.cardSurface,
        border: Border(bottom: BorderSide(color: AppColors.divider, width: 1)),
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.slateGray),
            onPressed: () => context.canPop() ? context.pop() : context.go('/machines'),
          ),
          const SizedBox(width: 8),
          const Text(
            'Machine Profile V2',
            style: TextStyle(
              color: AppColors.slateGray,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.auto_awesome, color: AppColors.primary),
            tooltip: 'Ask AI About This Machine',
            onPressed: () => context.go('/knowledge/search'),
          ),
          IconButton(
            icon: const Icon(Icons.edit_outlined, color: AppColors.primary),
            tooltip: 'Edit Machine',
            onPressed: () => context.push('/machines/${widget.machineId}/edit'),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline, color: AppColors.statusCritical),
            tooltip: 'Delete Machine',
            onPressed: () => _confirmDelete(context),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context, MachineModel machine) {
    Color statusColor;
    String statusLabel;

    switch (machine.currentStatus) {
      case MachineStatus.operational:
        statusColor = AppColors.statusHealthy;
        statusLabel = 'Operational';
        break;
      case MachineStatus.underMaintenance:
        statusColor = AppColors.statusWarning;
        statusLabel = 'Under Maintenance';
        break;
      case MachineStatus.offline:
        statusColor = AppColors.statusCritical;
        statusLabel = 'Offline';
        break;
    }

    return Column(
      children: [
        // ── Top Header Banner ──────────────────────────────────────────
        Container(
          padding: const EdgeInsets.all(20),
          color: AppColors.cardSurface,
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Machine Image / Placeholder
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: SizedBox(
                      width: 120,
                      height: 100,
                      child: machine.imageUrl != null && machine.imageUrl!.isNotEmpty
                          ? CachedNetworkImage(
                              imageUrl: machine.imageUrl!,
                              fit: BoxFit.cover,
                              placeholder: (_, __) => _imagePlaceholder(),
                              errorWidget: (_, __, ___) => _imagePlaceholder(),
                            )
                          : _imagePlaceholder(),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              machine.name,
                              style: const TextStyle(
                                color: AppColors.slateGray,
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: statusColor.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                statusLabel,
                                style: TextStyle(
                                  color: statusColor,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'ID: ${machine.machineId} • Type: ${machine.machineType} • Plant: ${machine.plant ?? "Foundry"} (${machine.location ?? "Bay 1"})',
                          style: const TextStyle(color: AppColors.steelGray, fontSize: 13),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            _badgeChip(Icons.description_outlined, '${machine.linkedDocumentsCount} Linked Manuals'),
                            const SizedBox(width: 8),
                            _badgeChip(Icons.build_outlined, '${machine.maintenanceCount} Maintenance Logs'),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Scan / View QR Code Button
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      side: const BorderSide(color: AppColors.primary),
                    ),
                    onPressed: () => _showQRModal(context, machine),
                    icon: const Icon(Icons.qr_code_2_rounded, size: 20),
                    label: const Text('Machine QR Tag'),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Navigation Tabs
              TabBar(
                controller: _tabController,
                labelColor: AppColors.primary,
                unselectedLabelColor: AppColors.steelGray,
                indicatorColor: AppColors.primary,
                tabs: const [
                  Tab(icon: Icon(Icons.info_outline, size: 18), text: 'Specs & Lubrication'),
                  Tab(icon: Icon(Icons.description_outlined, size: 18), text: 'Manuals & SOPs'),
                  Tab(icon: Icon(Icons.build_circle_outlined, size: 18), text: 'Maintenance History'),
                  Tab(icon: Icon(Icons.settings_input_component_outlined, size: 18), text: 'Spare Parts'),
                  Tab(icon: Icon(Icons.auto_awesome, size: 18), text: 'Factory Assistant'),
                ],
              ),
            ],
          ),
        ),

        // ── Tab Views ──────────────────────────────────────────────────
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _specsTab(machine, statusColor),
              _linkedDocumentsTab(context, machine),
              _maintenanceHistoryTab(context, machine),
              _sparePartsTab(context, machine),
              _machineAssistantTab(context, machine),
            ],
          ),
        ),
      ],
    );
  }

  Widget _badgeChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.lightGray,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.slateGray),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(fontSize: 12, color: AppColors.slateGray, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _specsTab(MachineModel machine, Color statusColor) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Technical Specifications & Details',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.slateGray),
                ),
                const SizedBox(height: 12),
                const Divider(color: AppColors.divider),
                _specRow('Machine ID', machine.machineId),
                _specRow('Machine Type', machine.machineType),
                _specRow('Manufacturer', machine.manufacturer ?? 'Not specified'),
                _specRow('Model Number', machine.model ?? 'Not specified'),
                _specRow('Serial Number', machine.serialNumber ?? 'N/A'),
                _specRow('Plant Area', machine.plant ?? 'Foundry Area'),
                _specRow('Department', machine.department ?? 'Production Line'),
                _specRow('Location / Bay', machine.location ?? 'Line 1'),
                _specRow('Capacity', machine.capacity ?? 'Standard'),
                _specRow('Operating Hours', '${machine.operatingHours} hrs'),
                _specRow('Maintenance Frequency', machine.maintenanceFrequency ?? 'Every 90 days'),
                _specRow('Installation Date', AppDateUtils.formatDisplay(AppDateUtils.tryParse(machine.installationDate))),
                _specRow('Last Maintenance Date', AppDateUtils.formatDisplay(AppDateUtils.tryParse(machine.lastMaintenanceDate))),
                _specRow('Next Maintenance Date', AppDateUtils.formatDisplay(AppDateUtils.tryParse(machine.nextMaintenanceDate))),
                if (machine.description != null && machine.description!.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  const Text('Description', style: TextStyle(color: AppColors.steelGray, fontSize: 13)),
                  const SizedBox(height: 4),
                  Text(machine.description!, style: const TextStyle(color: AppColors.slateGray, fontSize: 14)),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.water_drop_outlined, color: AppColors.primary),
                    SizedBox(width: 8),
                    Text('Lubrication Specifications & Schedules', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.slateGray)),
                  ],
                ),
                const SizedBox(height: 12),
                const Divider(color: AppColors.divider),
                _specRow('Required Oil Type', 'ISO VG 46 Anti-Wear Hydraulic Fluid'),
                _specRow('Oil Tank Capacity', '200 Liters'),
                _specRow('Oil Replacement Interval', 'Every 1,000 Operating Hours'),
                _specRow('Greasing Schedule', 'Every 30 Days'),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _machineAssistantTab(BuildContext context, MachineModel machine) {
    final controller = TextEditingController();

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Card(
            color: AppColors.primary.withValues(alpha: 0.05),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Icon(Icons.auto_awesome, color: AppColors.primary, size: 24),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Factory Assistant for ${machine.name}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(height: 2),
                        const Text('Ask about oil specs, SOPs, breakdown history, or compatible parts for this machine.', style: TextStyle(fontSize: 13, color: AppColors.steelGray)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView(
              children: [
                ActionChip(
                  avatar: const Icon(Icons.help_outline, size: 16, color: AppColors.primary),
                  label: const Text('Which hydraulic oil should I use for this machine?'),
                  onPressed: () => context.go('/knowledge/search'),
                ),
                const SizedBox(height: 8),
                ActionChip(
                  avatar: const Icon(Icons.help_outline, size: 16, color: AppColors.primary),
                  label: const Text('Show previous breakdown history and root cause'),
                  onPressed: () => context.go('/knowledge/search'),
                ),
                const SizedBox(height: 8),
                ActionChip(
                  avatar: const Icon(Icons.help_outline, size: 16, color: AppColors.primary),
                  label: const Text('Where is the spare bearing located in warehouse?'),
                  onPressed: () => context.go('/knowledge/search'),
                ),
              ],
            ),
          ),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    hintText: 'Ask Factory Assistant about ${machine.name}...',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  onSubmitted: (q) {
                    if (q.trim().isNotEmpty) context.go('/knowledge/search');
                  },
                ),
              ),
              const SizedBox(width: 10),
              ElevatedButton.icon(
                onPressed: () => context.go('/knowledge/search'),
                icon: const Icon(Icons.send_rounded),
                label: const Text('Ask Assistant'),
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _linkedDocumentsTab(BuildContext context, MachineModel machine) {
    return FutureBuilder(
      future: ref.read(knowledgeRepoProvider).fetchDocuments(machineId: machine.id),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator(color: AppColors.primary));
        }
        final docs = snapshot.data?.documents ?? [];

        if (docs.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.folder_open_outlined, size: 56, color: AppColors.steelGray),
                const SizedBox(height: 12),
                Text('No documents linked to ${machine.name} yet.', style: const TextStyle(color: AppColors.steelGray)),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: () => context.go('/knowledge'),
                  icon: const Icon(Icons.upload_file),
                  label: const Text('Upload Manual / SOP for Machine'),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(20),
          itemCount: docs.length,
          itemBuilder: (context, index) {
            final doc = docs[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: AppColors.lightGray,
                  child: Icon(Icons.description, color: AppColors.primary),
                ),
                title: Text(doc.filename, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('Category: ${doc.documentCategory} • Status: ${doc.processingStatus}'),
                trailing: IconButton(
                  icon: const Icon(Icons.chevron_right),
                  onPressed: () => context.push('/knowledge/documents/${doc.id}'),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _maintenanceHistoryTab(BuildContext context, MachineModel machine) {
    return FutureBuilder(
      future: ref.read(maintenanceRepositoryProvider).fetchRecords(machineId: machine.id),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator(color: AppColors.primary));
        }
        final records = snapshot.data?.records ?? [];

        if (records.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.build_circle_outlined, size: 56, color: AppColors.steelGray),
                const SizedBox(height: 12),
                Text('No maintenance logs recorded for ${machine.name}.', style: const TextStyle(color: AppColors.steelGray)),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: () => context.go('/maintenance'),
                  icon: const Icon(Icons.add),
                  label: const Text('Log Maintenance Task'),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(20),
          itemCount: records.length,
          itemBuilder: (context, index) {
            final rec = records[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: rec.maintenanceType == 'Breakdown'
                      ? AppColors.statusCritical.withValues(alpha: 0.1)
                      : AppColors.statusHealthy.withValues(alpha: 0.1),
                  child: Icon(
                    rec.maintenanceType == 'Breakdown' ? Icons.warning_amber : Icons.build,
                    color: rec.maintenanceType == 'Breakdown' ? AppColors.statusCritical : AppColors.statusHealthy,
                  ),
                ),
                title: Text(rec.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('Type: ${rec.maintenanceType} • Technician: ${rec.technicianName ?? "N/A"} • Downtime: ${rec.downtimeHours} hrs'),
                trailing: Text('\$${rec.cost}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              ),
            );
          },
        );
      },
    );
  }

  Widget _sparePartsTab(BuildContext context, MachineModel machine) {
    return FutureBuilder(
      future: ref.read(sparePartsRepositoryProvider).fetchSpareParts(machineId: machine.id),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator(color: AppColors.primary));
        }
        final parts = snapshot.data?.spareParts ?? [];

        if (parts.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.settings_input_component_outlined, size: 56, color: AppColors.steelGray),
                const SizedBox(height: 12),
                Text('No specific spare parts linked to ${machine.name}.', style: const TextStyle(color: AppColors.steelGray)),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: () => context.go('/spare-parts'),
                  icon: const Icon(Icons.inventory_2_outlined),
                  label: const Text('Open Spare Parts Inventory'),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(20),
          itemCount: parts.length,
          itemBuilder: (context, index) {
            final part = parts[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: AppColors.lightGray,
                  child: Icon(Icons.extension_outlined, color: AppColors.primary),
                ),
                title: Text('${part.name} (PN: ${part.partNumber})', style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('Category: ${part.category ?? "General"} • Location: ${part.storageLocation ?? "Store"}'),
                trailing: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: part.isLowStock ? AppColors.statusCritical.withValues(alpha: 0.1) : AppColors.statusHealthy.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Stock: ${part.quantityInStock} ${part.unitOfMeasure}',
                    style: TextStyle(
                      color: part.isLowStock ? AppColors.statusCritical : AppColors.statusHealthy,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _specRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          SizedBox(
            width: 180,
            child: Text(label, style: const TextStyle(color: AppColors.steelGray, fontSize: 14)),
          ),
          Expanded(
            child: Text(value, style: const TextStyle(color: AppColors.slateGray, fontSize: 14, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      color: AppColors.steelGray.withValues(alpha: 0.1),
      child: const Center(
        child: Icon(Icons.precision_manufacturing_outlined, size: 40, color: AppColors.steelGray),
      ),
    );
  }

  void _showQRModal(BuildContext context, MachineModel machine) {
    final qrData = machine.qrPayload ?? '{"type":"castcare_machine","id":"${machine.id}","machine_id":"${machine.machineId}"}';
    final qrApiUrl = 'https://api.qrserver.com/v1/create-qr-code/?size=240x240&data=${Uri.encodeComponent(qrData)}';

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.qr_code_scanner_rounded, color: AppColors.primary),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'QR Machine Tag: ${machine.name}',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.divider),
              ),
              child: Image.network(
                qrApiUrl,
                width: 200,
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Icon(Icons.qr_code_2_rounded, size: 120, color: AppColors.primary),
              ),
            ),
            const SizedBox(height: 16),
            SelectableText(
              'Machine ID: ${machine.machineId}',
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.primary),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Close')),
          FilledButton.icon(
            style: FilledButton.styleFrom(backgroundColor: AppColors.primary),
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('QR Tag print job submitted to factory printer.')),
              );
            },
            icon: const Icon(Icons.print, size: 16),
            label: const Text('Print QR Tag'),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Machine'),
        content: const Text('Are you sure you want to permanently delete this machine?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.statusCritical),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      try {
        final repo = ref.read(machineRepositoryProvider);
        await repo.deleteMachine(widget.machineId);
        ref.invalidate(machineListProvider);
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Machine deleted')),
          );
          context.go('/machines');
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Failed to delete machine: $e')),
          );
        }
      }
    }
  }
}
