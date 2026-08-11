import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../widgets/side_navigation_drawer.dart';

/// Reports & Documents Repository Screen.
class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  static const _folders = [
    {'title': 'Equipment Manuals', 'count': '12 Files', 'icon': Icons.folder_open_rounded},
    {'title': 'Maintenance Logs', 'count': '45 Files', 'icon': Icons.folder_open_rounded},
    {'title': 'Warranty Documents', 'count': '08 Files', 'icon': Icons.folder_open_rounded},
    {'title': 'Electrical Diagrams', 'count': '15 Files', 'icon': Icons.folder_open_rounded},
    {'title': 'Calibration Certificates', 'count': '10 Files', 'icon': Icons.folder_open_rounded},
    {'title': 'PLC Programs', 'count': '06 Files', 'icon': Icons.folder_open_rounded},
    {'title': 'Invoices & Purchase Orders', 'count': '20 Files', 'icon': Icons.folder_open_rounded},
  ];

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
            const SideNavigationDrawer(currentRoute: '/reports'),
          Expanded(
            child: Column(
              children: [
                _topBar(context, titleColor),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      Text('Reports & Documents', style: TextStyle(color: titleColor, fontSize: 22, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 2),
                      Text('Equipment manuals, warranty certificates & electrical schematics', style: TextStyle(color: subtitleColor, fontSize: 14)),
                      const SizedBox(height: 20),
                      ..._folders.map((item) => _itemCard(context, item, titleColor, subtitleColor)),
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
          Text('Document Repository', style: TextStyle(color: titleColor, fontSize: 20, fontWeight: FontWeight.w700)),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.view_in_ar_rounded, color: AppColors.primary),
            onPressed: () => context.go('/twin'),
          ),
        ],
      ),
    );
  }

  Widget _itemCard(BuildContext context, Map<String, dynamic> item, Color titleColor, Color subtitleColor) {
    return Card(
      child: InkWell(
        onTap: () {
          showDialog(
            context: context,
            builder: (ctx) => AlertDialog(
              title: Row(
                children: [
                  const Icon(Icons.folder, color: AppColors.primary),
                  const SizedBox(width: 10),
                  Text(item['title'] as String),
                ],
              ),
              content: SizedBox(
                width: 420,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _fileTile('Furnace_01_Manual_2024.pdf', '3.2 MB PDF'),
                    _fileTile('CNC_Machine_05_Schematic.pdf', '5.1 MB PDF'),
                    _fileTile('Compressor_02_Warranty.pdf', '1.8 MB PDF'),
                  ],
                ),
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
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(item['icon'] as IconData, color: AppColors.primary, size: 22),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item['title'] as String, style: TextStyle(color: titleColor, fontSize: 15, fontWeight: FontWeight.w600)),
                    Text(item['count'] as String, style: TextStyle(color: subtitleColor, fontSize: 12)),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: AppColors.steelGray, size: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _fileTile(String fileName, String meta) {
    return ListTile(
      leading: const Icon(Icons.picture_as_pdf, color: AppColors.statusCritical),
      title: Text(fileName, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
      subtitle: Text(meta, style: const TextStyle(fontSize: 11)),
      trailing: const Icon(Icons.download, size: 18, color: AppColors.primary),
      onTap: () {},
    );
  }
}
