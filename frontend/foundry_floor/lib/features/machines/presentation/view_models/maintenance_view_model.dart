import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/maintenance_repository.dart';

final maintenanceRepositoryProvider = Provider<MaintenanceRepository>((ref) {
  return MaintenanceRepository();
});

final maintenanceListProvider = FutureProvider.autoDispose((ref) async {
  final repo = ref.watch(maintenanceRepositoryProvider);
  return repo.fetchRecords();
});
