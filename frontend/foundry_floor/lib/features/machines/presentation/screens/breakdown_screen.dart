import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../widgets/side_navigation_drawer.dart';

/// Breakdown Incidents & Critical Alerts Screen.
class BreakdownScreen extends StatefulWidget {
  const BreakdownScreen({super.key});

  @override
  State<BreakdownScreen> createState() => _BreakdownScreenState();
}

class _BreakdownScreenState extends State<BreakdownScreen> {
  final List<Map<String, String>> _incidents = [
    {
      'machine': 'Lathe-03',
      'location': 'Machine Shop • Line 1',
      'issue': 'Spindle Motor Overheating & High Vibration',
      'time': '5h ago',
      'severity': 'Critical',
      'status': 'Under Repair',
    },
    {
      'machine': 'CNC Machine-05',
      'location': 'Machine Shop • Line 2',
      'issue': 'Coolant Pump Pressure Loss',
      'time': '1d ago',
      'severity': 'Warning',
      'status': 'Investigating',
    },
    {
      'machine': 'Shot Blasting Machine',
      'location': 'Surface Prep Area',
      'issue': 'Conveyor Belt Misalignment Stop',
      'time': '3d ago',
      'severity': 'Resolved',
      'status': 'Resolved',
    },
  ];

  void _showReportBreakdownModal(BuildContext context) {
    String selectedMachine = 'Lathe-03';
    String severity = 'Critical';
    final issueController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Row(
            children: [
              Icon(Icons.warning_amber_rounded, color: AppColors.statusCritical),
              SizedBox(width: 10),
              Text('Report Breakdown Incident'),
            ],
          ),
          content: SingleChildScrollView(
            child: SizedBox(
              width: 440,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Select Machine', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                  const SizedBox(height: 6),
                  DropdownButtonFormField<String>(
                    value: selectedMachine,
                    decoration: const InputDecoration(border: OutlineInputBorder()),
                    items: const [
                      DropdownMenuItem(value: 'Lathe-03', child: Text('Lathe-03 (Machine Shop Line 1)')),
                      DropdownMenuItem(value: 'CNC Machine-05', child: Text('CNC Machine-05 (Machine Shop Line 2)')),
                      DropdownMenuItem(value: 'Furnace-01', child: Text('Furnace-01 (Foundry Area)')),
                      DropdownMenuItem(value: 'Compressor-02', child: Text('Compressor-02 (Utility Area)')),
                    ],
                    onChanged: (v) => setModalState(() => selectedMachine = v!),
                  ),
                  const SizedBox(height: 14),

                  const Text('Severity Level', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                  const SizedBox(height: 6),
                  Row(
                    children: ['Critical', 'Warning', 'Minor'].map((sev) {
                      final isSel = severity == sev;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(sev),
                          selected: isSel,
                          onSelected: (_) => setModalState(() => severity = sev),
                          selectedColor: sev == 'Critical' ? AppColors.statusCritical : AppColors.statusWarning,
                          labelStyle: TextStyle(color: isSel ? Colors.white : AppColors.slateGray),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 14),

                  const Text('Issue Description', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                  const SizedBox(height: 6),
                  TextField(
                    controller: issueController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Describe the breakdown symptom or fault code...',
                    ),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: AppColors.statusCritical),
              onPressed: () {
                if (issueController.text.trim().isEmpty) return;
                setState(() {
                  _incidents.insert(0, {
                    'machine': selectedMachine,
                    'location': 'Foundry Floor',
                    'issue': issueController.text.trim(),
                    'time': 'Just now',
                    'severity': severity,
                    'status': 'Investigating',
                  });
                });
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Breakdown incident reported to maintenance team!')),
                );
              },
              child: const Text('Submit Report'),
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

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Row(
        children: [
          if (isDesktop)
            const SideNavigationDrawer(currentRoute: '/breakdown'),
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
                              Text('Breakdown Incidents', style: TextStyle(color: titleColor, fontSize: 22, fontWeight: FontWeight.w700)),
                              const SizedBox(height: 2),
                              Text('Active equipment failures, emergency logs & downtime tracking', style: TextStyle(color: subtitleColor, fontSize: 14)),
                            ],
                          ),
                          FilledButton.icon(
                            onPressed: () => _showReportBreakdownModal(context),
                            icon: const Icon(Icons.warning_amber_rounded, size: 18),
                            label: const Text('Report Breakdown'),
                            style: FilledButton.styleFrom(backgroundColor: AppColors.statusCritical),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      ..._incidents.map((item) => _itemCard(item, titleColor, subtitleColor)),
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
          Text('Breakdown Logs', style: TextStyle(color: titleColor, fontSize: 20, fontWeight: FontWeight.w700)),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.view_in_ar_rounded, color: AppColors.primary),
            onPressed: () => context.go('/twin'),
          ),
        ],
      ),
    );
  }

  Widget _itemCard(Map<String, String> item, Color titleColor, Color subtitleColor) {
    final bool isCritical = item['severity'] == 'Critical';

    return Card(
      child: InkWell(
        onTap: () {
          showDialog(
            context: context,
            builder: (ctx) => AlertDialog(
              title: Text('Breakdown Log: ${item['machine']}'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Location: ${item['location']}'),
                  const SizedBox(height: 8),
                  Text('Fault: ${item['issue']}', style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.statusCritical)),
                  const SizedBox(height: 8),
                  Text('Severity: ${item['severity']}'),
                  const SizedBox(height: 4),
                  Text('Status: ${item['status']}'),
                  const SizedBox(height: 4),
                  Text('Reported: ${item['time']}'),
                ],
              ),
              actions: [
                TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Close')),
              ],
            ),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: (isCritical ? AppColors.statusCritical : AppColors.statusWarning).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  isCritical ? Icons.warning_amber_rounded : Icons.build_circle_outlined,
                  color: isCritical ? AppColors.statusCritical : AppColors.statusWarning,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(item['machine']!, style: TextStyle(color: titleColor, fontSize: 16, fontWeight: FontWeight.w700)),
                        const SizedBox(width: 8),
                        Text('•  ${item['location']}', style: TextStyle(color: subtitleColor, fontSize: 13)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(item['issue']!, style: const TextStyle(color: AppColors.statusCritical, fontSize: 13, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(item['time']!, style: TextStyle(color: subtitleColor, fontSize: 12)),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: isCritical ? AppColors.statusCritical.withValues(alpha: 0.15) : AppColors.statusWarning.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      item['status']!,
                      style: TextStyle(
                        color: isCritical ? AppColors.statusCritical : AppColors.statusWarning,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
