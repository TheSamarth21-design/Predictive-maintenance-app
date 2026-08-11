import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/machine_model.dart';
import '../../data/repositories/machine_repository.dart';

/// Provides the shared [MachineRepository] instance.
final machineRepositoryProvider = Provider<MachineRepository>((ref) {
  return MachineRepository();
});

// ── Filter state ─────────────────────────────────────────────────────────────

/// Holds the current filter/search state for the machine list.
class MachineFilters {
  final String? machineType;
  final String? currentStatus;
  final String? plant;
  final String? search;

  const MachineFilters({
    this.machineType,
    this.currentStatus,
    this.plant,
    this.search,
  });

  MachineFilters copyWith({
    String? machineType,
    String? currentStatus,
    String? plant,
    String? search,
    bool clearMachineType = false,
    bool clearCurrentStatus = false,
    bool clearPlant = false,
    bool clearSearch = false,
  }) {
    return MachineFilters(
      machineType: clearMachineType ? null : (machineType ?? this.machineType),
      currentStatus: clearCurrentStatus ? null : (currentStatus ?? this.currentStatus),
      plant: clearPlant ? null : (plant ?? this.plant),
      search: clearSearch ? null : (search ?? this.search),
    );
  }

  bool get hasActiveFilters =>
      machineType != null || currentStatus != null || plant != null;
}

class MachineFiltersNotifier extends Notifier<MachineFilters> {
  @override
  MachineFilters build() => const MachineFilters();

  void update(MachineFilters Function(MachineFilters) cb) {
    state = cb(state);
  }

  void reset() => state = const MachineFilters();
}

final machineFiltersProvider =
    NotifierProvider<MachineFiltersNotifier, MachineFilters>(
  MachineFiltersNotifier.new,
);

// ── Machine list ─────────────────────────────────────────────────────────────

/// AsyncNotifier that manages the machine list state.
class MachineListViewModel extends AsyncNotifier<MachineListResponse> {
  @override
  FutureOr<MachineListResponse> build() async {
    final filters = ref.watch(machineFiltersProvider);
    final repo = ref.read(machineRepositoryProvider);
    return repo.fetchMachines(
      machineType: filters.machineType,
      currentStatus: filters.currentStatus,
      plant: filters.plant,
      search: filters.search,
    );
  }

  /// Force a refresh of the machine list.
  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async => build());
  }
}

final machineListProvider =
    AsyncNotifierProvider<MachineListViewModel, MachineListResponse>(
  MachineListViewModel.new,
);

// ── Dashboard stats (derived from machine list) ──────────────────────────────

class DashboardStats {
  final int total;
  final int operational;
  final int underMaintenance;
  final int offline;

  const DashboardStats({
    this.total = 0,
    this.operational = 0,
    this.underMaintenance = 0,
    this.offline = 0,
  });
}

final dashboardStatsProvider = Provider<AsyncValue<DashboardStats>>((ref) {
  final machineList = ref.watch(machineListProvider);
  return machineList.whenData((response) {
    final machines = response.machines;
    return DashboardStats(
      total: machines.length,
      operational: machines.where((m) => m.currentStatus == MachineStatus.operational).length,
      underMaintenance: machines.where((m) => m.currentStatus == MachineStatus.underMaintenance).length,
      offline: machines.where((m) => m.currentStatus == MachineStatus.offline).length,
    );
  });
});
