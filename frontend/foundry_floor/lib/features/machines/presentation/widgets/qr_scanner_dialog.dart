import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../view_models/machine_list_view_model.dart';

/// Camera QR Code Scanner Overlay Dialog.
class QRScannerDialog extends ConsumerStatefulWidget {
  const QRScannerDialog({super.key});

  @override
  ConsumerState<QRScannerDialog> createState() => _QRScannerDialogState();
}

class _QRScannerDialogState extends ConsumerState<QRScannerDialog> {
  final TextEditingController _manualInputCtrl = TextEditingController();

  @override
  void dispose() {
    _manualInputCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final titleColor = AppColors.titleColor(context);
    final subtitleColor = AppColors.subtitleColor(context);
    final machineState = ref.watch(machineListProvider);
    final machines = machineState.whenOrNull(data: (d) => d.machines) ?? [];

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      backgroundColor: AppColors.cardBg(context),
      child: Container(
        width: 480,
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                const Icon(Icons.qr_code_scanner_rounded, color: AppColors.primary, size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Plant Asset QR Scanner',
                    style: TextStyle(color: titleColor, fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Camera Viewfinder Box Simulation
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.primary, width: 2),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.camera_alt_outlined, color: Colors.white54, size: 44),
                      SizedBox(height: 10),
                      Text(
                        'Point camera at machine QR tag',
                        style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Scanning plant asset code...',
                        style: TextStyle(color: Colors.white54, fontSize: 12),
                      ),
                    ],
                  ),

                  Positioned(
                    top: 20,
                    left: 20,
                    child: Container(width: 20, height: 20, decoration: const BoxDecoration(border: Border(top: BorderSide(color: AppColors.primary, width: 3), left: BorderSide(color: AppColors.primary, width: 3)))),
                  ),
                  Positioned(
                    top: 20,
                    right: 20,
                    child: Container(width: 20, height: 20, decoration: const BoxDecoration(border: Border(top: BorderSide(color: AppColors.primary, width: 3), right: BorderSide(color: AppColors.primary, width: 3)))),
                  ),
                  Positioned(
                    bottom: 20,
                    left: 20,
                    child: Container(width: 20, height: 20, decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.primary, width: 3), left: BorderSide(color: AppColors.primary, width: 3)))),
                  ),
                  Positioned(
                    bottom: 20,
                    right: 20,
                    child: Container(width: 20, height: 20, decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.primary, width: 3), right: BorderSide(color: AppColors.primary, width: 3)))),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            Text('Registered Machine QR Tags:', style: TextStyle(color: subtitleColor, fontSize: 13, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),

            if (machines.isEmpty)
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text('No machines registered yet. Use form to create one.', style: TextStyle(color: AppColors.steelGray, fontSize: 12)),
              )
            else
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: machines.map((m) {
                  return ActionChip(
                    avatar: const Icon(Icons.qr_code_2_rounded, size: 16, color: AppColors.primary),
                    label: Text('${m.name} (${m.machineId})'),
                    onPressed: () {
                      Navigator.pop(context);
                      context.push('/machines/${m.id}');
                    },
                  );
                }).toList(),
              ),

            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _manualInputCtrl,
                    decoration: InputDecoration(
                      hintText: 'Enter Machine Code (e.g. CT07)...',
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: AppColors.primary),
                  onPressed: () {
                    final text = _manualInputCtrl.text.trim();
                    if (text.isNotEmpty) {
                      Navigator.pop(context);
                      context.push('/machines/$text');
                    }
                  },
                  child: const Text('Open'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
