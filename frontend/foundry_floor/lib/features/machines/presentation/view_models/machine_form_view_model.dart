import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../data/models/machine_model.dart';
import 'machine_list_view_model.dart';

/// State for the machine create/edit form.
class MachineFormState {
  final bool isSubmitting;
  final String? error;
  final MachineModel? savedMachine;

  const MachineFormState({
    this.isSubmitting = false,
    this.error,
    this.savedMachine,
  });

  MachineFormState copyWith({
    bool? isSubmitting,
    String? error,
    MachineModel? savedMachine,
    bool clearError = false,
  }) {
    return MachineFormState(
      isSubmitting: isSubmitting ?? this.isSubmitting,
      error: clearError ? null : (error ?? this.error),
      savedMachine: savedMachine ?? this.savedMachine,
    );
  }
}

/// Manages form submission for create and edit flows.
class MachineFormViewModel extends Notifier<MachineFormState> {
  @override
  MachineFormState build() => const MachineFormState();

  /// Upload an image and return the (mocked) URL.
  Future<String?> uploadImage(XFile image) async {
    try {
      final repo = ref.read(machineRepositoryProvider);
      return await repo.uploadImage(image);
    } catch (e) {
      state = state.copyWith(error: 'Image upload failed: $e');
      return null;
    }
  }

  /// Create a new machine from form data.
  Future<bool> createMachine(Map<String, dynamic> data) async {
    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      final repo = ref.read(machineRepositoryProvider);
      final machine = await repo.createMachine(data);
      state = state.copyWith(isSubmitting: false, savedMachine: machine);
      ref.invalidate(machineListProvider);
      return true;
    } catch (e) {
      state = state.copyWith(isSubmitting: false, error: 'Failed to create: $e');
      return false;
    }
  }

  /// Update an existing machine.
  Future<bool> updateMachine(String id, Map<String, dynamic> data) async {
    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      final repo = ref.read(machineRepositoryProvider);
      final machine = await repo.updateMachine(id, data);
      state = state.copyWith(isSubmitting: false, savedMachine: machine);
      ref.invalidate(machineListProvider);
      return true;
    } catch (e) {
      state = state.copyWith(isSubmitting: false, error: 'Failed to update: $e');
      return false;
    }
  }
}

final machineFormProvider =
    NotifierProvider.autoDispose<MachineFormViewModel, MachineFormState>(
  MachineFormViewModel.new,
);
