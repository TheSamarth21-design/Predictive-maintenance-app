import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/models/maintenance_model.dart';
import '../view_models/machine_list_view_model.dart';
import '../view_models/maintenance_view_model.dart';
import '../widgets/side_navigation_drawer.dart';

final maintenanceListProvider = FutureProvider.autoDispose((ref) async {
  final repo = ref.watch(maintenanceRepositoryProvider);
  return repo.fetchRecords();
});

final maintenanceStatsProvider = FutureProvider.autoDispose((ref) async {
  final repo = ref.watch(maintenanceRepositoryProvider);
  return repo.fetchStats();
});

/// Maintenance History & Scheduled Tasks Management Screen.
class MaintenanceScreen extends ConsumerStatefulWidget {
  const MaintenanceScreen({super.key});

  @override
  ConsumerState<MaintenanceScreen> createState() => _MaintenanceScreenState();
}

class _MaintenanceScreenState extends ConsumerState<MaintenanceScreen> {
  String? _selectedFilterType;

  void _showAddMaintenanceModal(BuildContext context) async {
    final machinesResponse = await ref.read(machineRepositoryProvider).fetchMachines();
    final machines = machinesResponse.machines;

    if (!context.mounted) return;
    if (machines.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please add at least one machine first.')),
      );
      return;
    }

    String selectedMachineId = machines.first.id;
    String selectedType = 'Preventive';
    String technicianName = 'Ramesh Patel';
    final titleController = TextEditingController(text: 'Routine Preventive Maintenance');
    final descController = TextEditingController(text: 'Checked bearings, oil levels, and hydraulic pressure.');
    final costController = TextEditingController(text: '150');
    final downtimeController = TextEditingController(text: '1.5');

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Row(
            children: [
              Icon(Icons.build_rounded, color: AppColors.primary),
              SizedBox(width: 10),
              Text('Log Maintenance Task'),
            ],
          ),
          content: SingleChildScrollView(
            child: SizedBox(
              width: 480,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Task Title', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                  const SizedBox(height: 6),
                  TextField(
                    controller: titleController,
                    decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'Task Title'),
                  ),
                  const SizedBox(height: 14),

                  const Text('Target Machine', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                  const SizedBox(height: 6),
                  DropdownButtonFormField<String>(
                    value: selectedMachineId,
                    decoration: const InputDecoration(border: OutlineInputBorder()),
                    items: machines
                        .map((m) => DropdownMenuItem(value: m.id, child: Text('${m.name} (${m.machineId})')))
                        .toList(),
                    onChanged: (v) => setModalState(() => selectedMachineId = v!),
                  ),
                  const SizedBox(height: 14),

                  const Text('Maintenance Type', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    children: ['Preventive', 'Breakdown', 'Inspection', 'Overhaul'].map((type) {
                      final isSel = selectedType == type;
                      return ChoiceChip(
                        label: Text(type),
                        selected: isSel,
                        onSelected: (_) => setModalState(() => selectedType = type),
                        selectedColor: AppColors.primary,
                        labelStyle: TextStyle(color: isSel ? Colors.white : AppColors.slateGray),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 14),

                  const Text('Technician Name', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                  const SizedBox(height: 6),
                  TextField(
                    onChanged: (v) => technicianName = v,
                    controller: TextEditingController(text: technicianName),
                    decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'Technician Name'),
                  ),
                  const SizedBox(height: 14),

                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Downtime (Hours)', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                            const SizedBox(height: 6),
                            TextField(
                              controller: downtimeController,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(border: OutlineInputBorder(), hintText: '0.0'),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Cost (\$)', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                            const SizedBox(height: 6),
                            TextField(
                              controller: costController,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(border: OutlineInputBorder(), hintText: '0.0'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  const Text('Description / Work Summary', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                  const SizedBox(height: 6),
                  TextField(
                    controller: descController,
                    maxLines: 2,
                    decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'Work details...'),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: AppColors.primary),
              onPressed: () async {
                try {
                  await ref.read(maintenanceRepositoryProvider).createRecord({
                    'machine_id': selectedMachineId,
                    'title': titleController.text,
                    'maintenance_type': selectedType,
                    'technician_name': technicianName,
                    'description': descController.text,
                    'downtime_hours': double.tryParse(downtimeController.text) ?? 0.0,
                    'cost': double.tryParse(costController.text) ?? 0.0,
                    'status': 'Completed',
                  });
                  ref.invalidate(maintenanceListProvider);
                  ref.invalidate(maintenanceStatsProvider);
                  if (context.mounted) {
                    Navigator.pop(ctx);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Maintenance record logged successfully!')),
                    );
                  }
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Failed to create record: $e')),
                    );
                  }
                }
              },
              child: const Text('Save Record'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 900;
    final titleColor = AppColors.titleColor(context);
    final subtitleColor = AppColors.subtitleColor(context);
    final recordsAsync = ref.watch(maintenanceListProvider);
    final statsAsync = ref.watch(maintenanceStatsProvider);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Row(
        children: [
          if (isDesktop)
            const SideNavigationDrawer(currentRoute: '/maintenance'),
          Expanded(
            child: Column(
              children: [
                _topBar(context, titleColor),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Maintenance Operations', style: TextStyle(color: titleColor, fontSize: 22, fontWeight: FontWeight.w700)),
                              const SizedBox(height: 2),
                              Text('Preventive schedules, breakdown logs & cost tracking', style: TextStyle(color: subtitleColor, fontSize: 14)),
                            ],
                          ),
                          FilledButton.icon(
                            onPressed: () => _showAddMaintenanceModal(context),
                            icon: const Icon(Icons.add, size: 18),
                            label: const Text('Log Maintenance'),
                            style: FilledButton.styleFrom(backgroundColor: AppColors.primary),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // Metrics Cards Row
                      statsAsync.when(
                        data: (stats) => Row(
                          children: [
                            Expanded(child: _metricCard('Total Tasks', '${stats["total_records"] ?? 0}', Icons.build, AppColors.primary)),
                            const SizedBox(width: 12),
                            Expanded(child: _metricCard('Breakdowns', '${stats["breakdowns"] ?? 0}', Icons.warning_amber, AppColors.statusCritical)),
                            const SizedBox(width: 12),
                            Expanded(child: _metricCard('Downtime', '${stats["total_downtime_hours"] ?? 0} hrs', Icons.timer_outlined, AppColors.statusWarning)),
                            const SizedBox(width: 12),
                            Expanded(child: _metricCard('Total Cost', '\$${stats["total_maintenance_cost"] ?? 0}', Icons.attach_money, AppColors.statusHealthy)),
                          ],
                        ),
                        loading: () => const SizedBox.shrink(),
                        error: (_, __) => const SizedBox.shrink(),
                      ),

                      const SizedBox(height: 20),

                      // Filter chips
                      Row(
                        children: [
                          ChoiceChip(
                            label: const Text('All Logs'),
                            selected: _selectedFilterType == null,
                            onSelected: (_) => setState(() => _selectedFilterType = null),
                          ),
                          const SizedBox(width: 8),
                          ChoiceChip(
                            label: const Text('Preventive'),
                            selected: _selectedFilterType == 'Preventive',
                            onSelected: (_) => setState(() => _selectedFilterType = 'Preventive'),
                          ),
                          const SizedBox(width: 8),
                          ChoiceChip(
                            label: const Text('Breakdown'),
                            selected: _selectedFilterType == 'Breakdown',
                            onSelected: (_) => setState(() => _selectedFilterType = 'Breakdown'),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // Records list
                      recordsAsync.when(
                        data: (data) {
                          var records = data.records;
                          if (_selectedFilterType != null) {
                            records = records.where((r) => r.maintenanceType == _selectedFilterType).toList();
                          }

                          if (records.isEmpty) {
                            return const Padding(
                              padding: EdgeInsets.all(40),
                              child: Center(
                                child: Text('No maintenance records found.', style: TextStyle(color: AppColors.steelGray)),
                              ),
                            );
                          }

                          return Column(
                            children: records.map((item) => _itemCard(context, item, titleColor, subtitleColor)).toList(),
                          );
                        },
                        loading: () => const Center(child: CircularProgressIndicator(color: AppColors.primary)),
                        error: (e, _) => Center(child: Text('Error loading maintenance logs: $e')),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _metricCard(String title, String value, IconData icon, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: color.withValues(alpha: 0.15),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: AppColors.steelGray, fontSize: 12)),
                Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.slateGray)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _topBar(BuildContext context, Color titleColor) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: AppColors.cardBg(context),
        border: const Border(bottom: BorderSide(color: AppColors.divider, width: 1)),
      ),
      child: Row(
        children: [
          Text('Maintenance Hub', style: TextStyle(color: titleColor, fontSize: 20, fontWeight: FontWeight.w700)),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.primary),
            onPressed: () => context.go('/knowledge/search'),
          ),
        ],
      ),
    );
  }

  Widget _itemCard(BuildContext context, MaintenanceRecordModel item, Color titleColor, Color subtitleColor) {
    final isBreakdown = item.maintenanceType == 'Breakdown';
    final cardColor = isBreakdown ? AppColors.statusCritical : AppColors.statusHealthy;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: cardColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(isBreakdown ? Icons.warning_amber : Icons.build_rounded, color: cardColor, size: 22),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title, style: TextStyle(color: titleColor, fontSize: 16, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  Text(
                    'Type: ${item.maintenanceType}  |  Tech: ${item.technicianName ?? "N/A"}  |  Cost: \$${item.cost}  |  Downtime: ${item.downtimeHours}h',
                    style: TextStyle(color: subtitleColor, fontSize: 13),
                  ),
                  if (item.description != null && item.description!.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(item.description!, style: const TextStyle(color: AppColors.steelGray, fontSize: 12)),
                  ],
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: cardColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    item.status,
                    style: TextStyle(color: cardColor, fontSize: 11, fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
