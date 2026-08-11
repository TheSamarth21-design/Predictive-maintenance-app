import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/models/vendor_model.dart';
import '../view_models/vendor_view_model.dart';
import '../widgets/side_navigation_drawer.dart';

final vendorListProvider = FutureProvider.autoDispose((ref) async {
  final repo = ref.watch(vendorRepositoryProvider);
  return repo.fetchVendors();
});

/// Industrial Vendor Directory & Supplier Management Screen.
class VendorScreen extends ConsumerStatefulWidget {
  const VendorScreen({super.key});

  @override
  ConsumerState<VendorScreen> createState() => _VendorScreenState();
}

class _VendorScreenState extends ConsumerState<VendorScreen> {
  final TextEditingController _searchController = TextEditingController();

  void _showAddVendorModal(BuildContext context) {
    final nameController = TextEditingController();
    final phoneController = TextEditingController(text: '+91-79-4020-5000');
    final emailController = TextEditingController(text: 'service@vendor.com');
    final addressController = TextEditingController(text: 'GIDC Industrial Estate, Sanand, Gujarat');
    final gstController = TextEditingController(text: '24AAACI1234F1Z9');
    final emergencyController = TextEditingController(text: '+91-98765-43210 (24x7 Hotline)');
    final productsController = TextEditingController(text: 'Hydraulic Cylinders, Inductors, Power Supplies');
    final machinesController = TextEditingController(text: 'Furnace CT07, Furnace CT08');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.storefront_rounded, color: AppColors.primary),
            SizedBox(width: 10),
            Text('Register Equipment Vendor'),
          ],
        ),
        content: SingleChildScrollView(
          child: SizedBox(
            width: 480,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Vendor / Supplier Name', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: phoneController,
                        decoration: const InputDecoration(labelText: 'Primary Phone', border: OutlineInputBorder()),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: emailController,
                        decoration: const InputDecoration(labelText: 'Support Email', border: OutlineInputBorder()),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: gstController,
                        decoration: const InputDecoration(labelText: 'GST Number', border: OutlineInputBorder()),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: emergencyController,
                        decoration: const InputDecoration(labelText: '24x7 Emergency Contact', border: OutlineInputBorder()),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: addressController,
                  decoration: const InputDecoration(labelText: 'Factory / Warehouse Address', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: productsController,
                  decoration: const InputDecoration(labelText: 'Products Supplied', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: machinesController,
                  decoration: const InputDecoration(labelText: 'Supported Machines (e.g. CT07)', border: OutlineInputBorder()),
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.primary),
            onPressed: () async {
              if (nameController.text.trim().isEmpty) return;
              try {
                await ref.read(vendorRepositoryProvider).createVendor({
                  'name': nameController.text.trim(),
                  'phone': phoneController.text.trim(),
                  'email': emailController.text.trim(),
                  'address': addressController.text.trim(),
                  'gst_number': gstController.text.trim(),
                  'emergency_contact': emergencyController.text.trim(),
                  'products_supplied': productsController.text.trim(),
                  'machines_supported': machinesController.text.trim(),
                });
                ref.invalidate(vendorListProvider);
                if (context.mounted) {
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Vendor registered successfully!')),
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Failed to add vendor: $e')),
                  );
                }
              }
            },
            child: const Text('Save Vendor'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width >= 900;
    final titleColor = AppColors.titleColor(context);
    final subtitleColor = AppColors.subtitleColor(context);
    final vendorsAsync = ref.watch(vendorListProvider);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Row(
        children: [
          if (isDesktop)
            const SideNavigationDrawer(currentRoute: '/vendors'),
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
                              Text('Vendor Directory', style: TextStyle(color: titleColor, fontSize: 22, fontWeight: FontWeight.w700)),
                              const SizedBox(height: 2),
                              Text('Equipment OEMs, spare parts suppliers & emergency contacts', style: TextStyle(color: subtitleColor, fontSize: 14)),
                            ],
                          ),
                          FilledButton.icon(
                            onPressed: () => _showAddVendorModal(context),
                            icon: const Icon(Icons.add, size: 18),
                            label: const Text('Add Vendor'),
                            style: FilledButton.styleFrom(backgroundColor: AppColors.primary),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      TextField(
                        controller: _searchController,
                        onChanged: (_) => setState(() {}),
                        decoration: InputDecoration(
                          hintText: 'Search vendors by name, products, or GST number...',
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                      ),

                      const SizedBox(height: 20),

                      vendorsAsync.when(
                        data: (response) {
                          var vendors = response.vendors;
                          final q = _searchController.text.trim().toLowerCase();

                          if (q.isNotEmpty) {
                            vendors = vendors.where((v) =>
                              v.name.toLowerCase().contains(q) ||
                              (v.productsSupplied != null && v.productsSupplied!.toLowerCase().contains(q)) ||
                              (v.gstNumber != null && v.gstNumber!.toLowerCase().contains(q))
                            ).toList();
                          }

                          if (vendors.isEmpty) {
                            return const Padding(
                              padding: EdgeInsets.all(40),
                              child: Center(
                                child: Text('No registered vendors found.', style: TextStyle(color: AppColors.steelGray)),
                              ),
                            );
                          }

                          return Column(
                            children: vendors.map((vendor) => _vendorCard(context, vendor, titleColor, subtitleColor)).toList(),
                          );
                        },
                        loading: () => const Center(child: CircularProgressIndicator(color: AppColors.primary)),
                        error: (e, _) => Center(child: Text('Error loading vendors: $e')),
                      ),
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
          Text('Supplier & Vendor Directory', style: TextStyle(color: titleColor, fontSize: 20, fontWeight: FontWeight.w700)),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.primary),
            onPressed: () => context.go('/knowledge/search'),
          ),
        ],
      ),
    );
  }

  Widget _vendorCard(BuildContext context, VendorModel v, Color titleColor, Color subtitleColor) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: AppColors.primary.withValues(alpha: 0.12),
                  child: const Icon(Icons.storefront_rounded, color: AppColors.primary, size: 22),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(v.name, style: TextStyle(color: titleColor, fontSize: 17, fontWeight: FontWeight.w700)),
                          if (v.gstNumber != null && v.gstNumber!.isNotEmpty) ...[
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(4)),
                              child: Text('GST: ${v.gstNumber}', style: const TextStyle(color: AppColors.primary, fontSize: 11, fontWeight: FontWeight.bold)),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(v.address ?? 'No location address recorded', style: TextStyle(color: subtitleColor, fontSize: 13)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(),
            const SizedBox(height: 8),

            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Products Supplied:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.steelGray)),
                      Text(v.productsSupplied ?? 'General Equipment', style: TextStyle(color: titleColor, fontSize: 13)),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Supported Machinery:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: AppColors.steelGray)),
                      Text(v.machinesSupported ?? 'Main Plant Machines', style: TextStyle(color: titleColor, fontSize: 13)),
                    ],
                  ),
                ),
              ],
            ),

            if (v.emergencyContact != null && v.emergencyContact!.isNotEmpty) ...[
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: AppColors.statusCritical.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                child: Row(
                  children: [
                    const Icon(Icons.phone_in_talk_rounded, color: AppColors.statusCritical, size: 18),
                    const SizedBox(width: 8),
                    Text('24x7 Emergency Contact: ${v.emergencyContact}', style: const TextStyle(color: AppColors.statusCritical, fontSize: 12, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ],

            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Calling vendor support: ${v.phone}')));
                  },
                  icon: const Icon(Icons.call, size: 16),
                  label: Text(v.phone ?? 'Call Support'),
                ),
                const SizedBox(width: 8),
                OutlinedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Opening email client for: ${v.email}')));
                  },
                  icon: const Icon(Icons.email, size: 16),
                  label: Text(v.email ?? 'Email Vendor'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
