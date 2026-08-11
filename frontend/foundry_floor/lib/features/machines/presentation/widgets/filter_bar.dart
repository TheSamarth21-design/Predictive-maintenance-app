import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/models/machine_model.dart';
import '../view_models/machine_list_view_model.dart';

/// Horizontal scrolling filter pills for machine type and status.
class FilterBar extends ConsumerWidget {
  const FilterBar({super.key});

  static const _machineTypes = [
    'Induction Furnace',
    'Sand Mixer',
    'Molding Machine',
    'CNC Machine',
    'Shot Blasting',
    'Ladle',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filters = ref.watch(machineFiltersProvider);

    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          // ── Status filter ──────────────────────────────────────
          _buildPill(
            context: context,
            label: 'All',
            selected: filters.currentStatus == null,
            onSelected: (_) {
              ref.read(machineFiltersProvider.notifier).update(
                    (f) => f.copyWith(clearCurrentStatus: true),
                  );
            },
          ),
          for (final status in MachineStatus.values)
            _buildPill(
              context: context,
              label: status.displayName,
              selected: filters.currentStatus == status.displayName,
              onSelected: (selected) {
                ref.read(machineFiltersProvider.notifier).update(
                      (f) => selected
                          ? f.copyWith(currentStatus: status.displayName)
                          : f.copyWith(clearCurrentStatus: true),
                    );
              },
            ),

          // ── Divider ────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
            child: Container(
              width: 1,
              color: AppColors.divider,
            ),
          ),

          // ── Type filter ────────────────────────────────────────
          for (final type in _machineTypes)
            _buildPill(
              context: context,
              label: type,
              selected: filters.machineType == type,
              onSelected: (selected) {
                ref.read(machineFiltersProvider.notifier).update(
                      (f) => selected
                          ? f.copyWith(machineType: type)
                          : f.copyWith(clearMachineType: true),
                    );
              },
            ),
        ],
      ),
    );
  }

  Widget _buildPill({
    required BuildContext context,
    required String label,
    required bool selected,
    required ValueChanged<bool> onSelected,
  }) {
    return Padding(
      padding: const EdgeInsets.only(right: 6),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        child: ChoiceChip(
          label: Text(label),
          selected: selected,
          onSelected: onSelected,
          selectedColor: AppColors.textPrimary,
          backgroundColor: AppColors.surfaceLight,
          side: BorderSide(
            color: selected ? AppColors.textPrimary : AppColors.divider,
          ),
          labelStyle: TextStyle(
            color: selected ? Colors.white : AppColors.textSecondary,
            fontWeight: selected ? FontWeight.w500 : FontWeight.w400,
            fontSize: 12,
            letterSpacing: -0.1,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          showCheckmark: false,
          padding: const EdgeInsets.symmetric(horizontal: 6),
          visualDensity: VisualDensity.compact,
        ),
      ),
    );
  }
}
