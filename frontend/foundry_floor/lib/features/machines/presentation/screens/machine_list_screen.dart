import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../view_models/machine_list_view_model.dart';
import '../widgets/global_search_dialog.dart';
import '../widgets/machine_card.dart';
import '../widgets/qr_scanner_dialog.dart';
import '../widgets/side_navigation_drawer.dart';

/// Machines List Screen with real-time instant search & status filters.
class MachineListScreen extends ConsumerStatefulWidget {
  const MachineListScreen({super.key});

  @override
  ConsumerState<MachineListScreen> createState() => _MachineListScreenState();
}

class _MachineListScreenState extends ConsumerState<MachineListScreen> {
  late TextEditingController _searchController;
  int _selectedFilterIndex = 0;

  static const _filterOptions = [
    {'label': 'All (120)', 'status': null},
    {'label': 'Healthy (92)', 'status': 'Operational'},
    {'label': 'Warning (18)', 'status': 'Under Maintenance'},
    {'label': 'Critical (10)', 'status': 'Offline'},
  ];

  @override
  void initState() {
    super.initState();
    final initialSearch = ref.read(machineFiltersProvider).search ?? '';
    _searchController = TextEditingController(text: initialSearch);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    ref.read(machineFiltersProvider.notifier).update(
          (f) => value.trim().isEmpty ? f.copyWith(clearSearch: true) : f.copyWith(search: value.trim()),
        );
  }

  void _clearSearch() {
    _searchController.clear();
    ref.read(machineFiltersProvider.notifier).update((f) => f.copyWith(clearSearch: true));
  }

  @override
  Widget build(BuildContext context) {
    final filters = ref.watch(machineFiltersProvider);
    final machineListAsync = ref.watch(machineListProvider);
    final isDesktop = MediaQuery.of(context).size.width >= 900;
    final titleColor = AppColors.titleColor(context);
    final subtitleColor = AppColors.subtitleColor(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Row(
        children: [
          // ── Left Navigation Sidebar ──────────────────────────────────
          if (isDesktop)
            const SideNavigationDrawer(currentRoute: '/machines'),

          // ── Main Content Area ────────────────────────────────────────
          Expanded(
            child: Column(
              children: [
                // Top App Bar
                _topAppBar(context, titleColor),

                // Search & Filter Header
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                  child: Row(
                    children: [
                      // Search field
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          onChanged: _onSearchChanged,
                          decoration: InputDecoration(
                            hintText: 'Search machines by name, ID, plant, location or type...',
                            prefixIcon: const Icon(Icons.search, size: 20, color: AppColors.primary),
                            suffixIcon: _searchController.text.isNotEmpty
                                ? IconButton(
                                    icon: const Icon(Icons.clear, size: 18, color: AppColors.steelGray),
                                    onPressed: _clearSearch,
                                  )
                                : null,
                            fillColor: AppColors.cardBg(context),
                            filled: true,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(color: AppColors.divider),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      InkWell(
                        onTap: () {
                          showDialog(
                            context: context,
                            builder: (ctx) => GlobalSearchDialog(initialQuery: _searchController.text),
                          );
                        },
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.travel_explore_rounded, color: Colors.white, size: 18),
                              SizedBox(width: 6),
                              Text('All Depts', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Filter Pill Chips
                SizedBox(
                  height: 38,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: _filterOptions.length,
                    itemBuilder: (context, index) {
                      final isSelected = _selectedFilterIndex == index;
                      final option = _filterOptions[index];

                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(option['label'] as String),
                          selected: isSelected,
                          onSelected: (_) {
                            setState(() => _selectedFilterIndex = index);
                            final status = option['status']?.toString();
                            ref.read(machineFiltersProvider.notifier).update(
                                  (f) => status != null
                                      ? f.copyWith(currentStatus: status)
                                      : f.copyWith(clearCurrentStatus: true),
                                );
                          },
                          selectedColor: AppColors.primary,
                          backgroundColor: AppColors.cardBg(context),
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.white : titleColor,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                            fontSize: 13,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: BorderSide(
                              color: isSelected ? AppColors.primary : AppColors.divider,
                            ),
                          ),
                          showCheckmark: false,
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 12),

                // Machine Cards List
                Expanded(
                  child: machineListAsync.when(
                    data: (response) {
                      final searchQuery = (filters.search ?? '').toLowerCase();

                      // Client-side instant filter fallback for responsive matching
                      final machines = response.machines.where((m) {
                        if (searchQuery.isEmpty) return true;
                        final name = m.name.toLowerCase();
                        final id = m.machineId.toLowerCase();
                        final plant = (m.plant ?? '').toLowerCase();
                        final loc = (m.location ?? '').toLowerCase();
                        final type = m.machineType.toLowerCase();
                        final status = m.currentStatus.name.toLowerCase();

                        return name.contains(searchQuery) ||
                            id.contains(searchQuery) ||
                            plant.contains(searchQuery) ||
                            loc.contains(searchQuery) ||
                            type.contains(searchQuery) ||
                            status.contains(searchQuery);
                      }).toList();

                      if (machines.isEmpty) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.search_off_rounded, size: 48, color: AppColors.steelGray),
                              const SizedBox(height: 12),
                              Text(
                                searchQuery.isNotEmpty
                                    ? 'No machines matching "$searchQuery"'
                                    : 'No machines found in plant inventory',
                                style: TextStyle(color: subtitleColor, fontSize: 15, fontWeight: FontWeight.w600),
                              ),
                              if (searchQuery.isNotEmpty) ...[
                                const SizedBox(height: 12),
                                OutlinedButton(
                                  onPressed: _clearSearch,
                                  child: const Text('Clear Search'),
                                ),
                              ],
                            ],
                          ),
                        );
                      }

                      return ListView.builder(
                        padding: const EdgeInsets.fromLTRB(12, 0, 12, 100),
                        itemCount: machines.length,
                        itemBuilder: (context, index) {
                          final machine = machines[index];
                          return MachineCard(
                            machine: machine,
                            onTap: () => context.push('/machines/${machine.id}'),
                          );
                        },
                      );
                    },
                    loading: () => const Center(
                      child: CircularProgressIndicator(color: AppColors.primary),
                    ),
                    error: (e, _) => Center(
                      child: Text('Error loading machines: $e', style: const TextStyle(color: AppColors.statusCritical)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/machines-new'),
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: Colors.white, size: 22),
      ),
    );
  }

  Widget _topAppBar(BuildContext context, Color titleColor) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: AppColors.cardBg(context),
        border: const Border(bottom: BorderSide(color: AppColors.divider, width: 1)),
      ),
      child: Row(
        children: [
          Text(
            'Machines Inventory',
            style: TextStyle(
              color: titleColor,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.qr_code_scanner_rounded, color: AppColors.primary),
            tooltip: 'Scan Machine QR',
            onPressed: () => showDialog(
              context: context,
              builder: (ctx) => const QRScannerDialog(),
            ),
          ),
        ],
      ),
    );
  }
}
