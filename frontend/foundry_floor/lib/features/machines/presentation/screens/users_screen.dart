import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../widgets/side_navigation_drawer.dart';

/// User & Team Management Screen.
class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  final List<Map<String, dynamic>> _users = [
    {
      'name': 'Rajesh Kumar',
      'role': 'Plant Administrator',
      'email': 'rajesh.kumar@castcare.io',
      'badge': 'Admin',
      'color': AppColors.primary,
    },
    {
      'name': 'Ramesh Patel',
      'role': 'Senior Maintenance Engineer',
      'email': 'ramesh.p@castcare.io',
      'badge': 'Engineer',
      'color': AppColors.statusHealthy,
    },
    {
      'name': 'Suresh Kumar',
      'role': 'Mechanical Technician',
      'email': 'suresh.k@castcare.io',
      'badge': 'Technician',
      'color': AppColors.statusMaintenance,
    },
    {
      'name': 'Amit Singh',
      'role': 'Electrical Systems Technician',
      'email': 'amit.s@castcare.io',
      'badge': 'Technician',
      'color': AppColors.statusMaintenance,
    },
  ];

  void _showAddUserModal(BuildContext context) {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    String role = 'Engineer';

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Row(
            children: [
              Icon(Icons.person_add_outlined, color: AppColors.primary),
              SizedBox(width: 10),
              Text('Add Plant Team Member'),
            ],
          ),
          content: SizedBox(
            width: 420,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Full Name', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: emailController,
                  decoration: const InputDecoration(labelText: 'Email Address', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: role,
                  decoration: const InputDecoration(labelText: 'Access Role', border: OutlineInputBorder()),
                  items: const [
                    DropdownMenuItem(value: 'Admin', child: Text('Plant Administrator (Admin)')),
                    DropdownMenuItem(value: 'Engineer', child: Text('Maintenance Engineer')),
                    DropdownMenuItem(value: 'Technician', child: Text('Technician')),
                  ],
                  onChanged: (v) => setModalState(() => role = v!),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: AppColors.primary),
              onPressed: () {
                if (nameController.text.trim().isEmpty) return;
                setState(() {
                  _users.add({
                    'name': nameController.text.trim(),
                    'role': '$role Staff',
                    'email': emailController.text.trim().isEmpty ? 'user@castcare.io' : emailController.text.trim(),
                    'badge': role,
                    'color': role == 'Admin'
                        ? AppColors.primary
                        : (role == 'Engineer' ? AppColors.statusHealthy : AppColors.statusMaintenance),
                  });
                });
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('New team member added!')),
                );
              },
              child: const Text('Add Member'),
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
            const SideNavigationDrawer(currentRoute: '/users'),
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
                              Text('User Management', style: TextStyle(color: titleColor, fontSize: 22, fontWeight: FontWeight.w700)),
                              const SizedBox(height: 2),
                              Text('Plant engineers, technicians & access role permissions', style: TextStyle(color: subtitleColor, fontSize: 14)),
                            ],
                          ),
                          FilledButton.icon(
                            onPressed: () => _showAddUserModal(context),
                            icon: const Icon(Icons.person_add_outlined, size: 18),
                            label: const Text('Add User'),
                            style: FilledButton.styleFrom(backgroundColor: AppColors.primary),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      ..._users.map((item) => _itemCard(item, titleColor, subtitleColor)),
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
          Text('Users & Roles', style: TextStyle(color: titleColor, fontSize: 20, fontWeight: FontWeight.w700)),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.view_in_ar_rounded, color: AppColors.primary),
            onPressed: () => context.go('/twin'),
          ),
        ],
      ),
    );
  }

  Widget _itemCard(Map<String, dynamic> item, Color titleColor, Color subtitleColor) {
    final Color color = item['color'] as Color;

    return Card(
      child: InkWell(
        onTap: () {
          showDialog(
            context: context,
            builder: (ctx) => AlertDialog(
              title: Text(item['name'] as String),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Role: ${item['role']}'),
                  const SizedBox(height: 6),
                  Text('Email: ${item['email']}'),
                  const SizedBox(height: 6),
                  Text('Permission Level: ${item['badge']}'),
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
              CircleAvatar(
                radius: 20,
                backgroundColor: color,
                child: Text(
                  (item['name'] as String).substring(0, 1),
                  style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item['name'] as String, style: TextStyle(color: titleColor, fontSize: 16, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    Text('${item['role']}   •   ${item['email']}', style: TextStyle(color: subtitleColor, fontSize: 13)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  item['badge'] as String,
                  style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
