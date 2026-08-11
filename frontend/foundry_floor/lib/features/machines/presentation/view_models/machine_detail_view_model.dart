import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/machine_model.dart';
import 'machine_list_view_model.dart';

final machineDetailProvider =
    FutureProvider.autoDispose.family<MachineModel, String>((ref, id) async {
  final repo = ref.read(machineRepositoryProvider);
  return repo.fetchMachineById(id);
});
