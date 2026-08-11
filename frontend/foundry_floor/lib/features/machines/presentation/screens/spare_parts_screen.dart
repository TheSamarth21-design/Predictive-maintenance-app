import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/models/spare_part_model.dart';
import '../view_models/spare_parts_view_model.dart';
import '../widgets/side_navigation_drawer.dart';

final sparePartsListProvider = FutureProvider.autoDispose((ref) async {
  final repo = ref.watch(sparePartsRepositoryProvider);
  return repo.fetchSpareParts();
});

/// Spare Parts Catalog & Inventory Management Screen.
class SparePartsScreen extends ConsumerStatefulWidget {
  const SparePartsScreen({super.key});

  @override
  ConsumerState<SparePartsScreen> createState() => _SparePartsScreenState();
}

class _SparePartsScreenState extends ConsumerState<SparePartsScreen> {
  bool _lowStockOnly = false;
  final TextEditingController _searchController = TextEditingController();

  void _showAddPartModal(BuildContext context) {
    final partNumberController = TextEditingController(text: 'PN-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}');
    final nameController = TextEditingController();
    final categoryController = TextEditingController(text: 'Mechanical');
    final stockController = TextEditingController(text: '10');
    final minStockController = TextEditingController(text: '3');
    final locationController = TextEditingController(text: 'Rack A-04');
    final costController = TextEditingController(text: '45.00');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.inventory_2_outlined, color: AppColors.primary),
            SizedBox(width: 10),
            Text('Add Spare Component'),
          ],
        ),
        content: SingleChildScrollView(
          child: SizedBox(
            width: 440,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: partNumberController,
                  decoration: const InputDecoration(labelText: 'Part Number / SKU', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Part Name', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: categoryController,
                  decoration: const InputDecoration(labelText: 'Category', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: stockController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Initial Stock', border: OutlineInputBorder()),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: minStockController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Min Stock Level', border: OutlineInputBorder()),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: locationController,
                        decoration: const InputDecoration(labelText: 'Warehouse Location', border: OutlineInputBorder()),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: costController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Unit Cost (\$)', border: OutlineInputBorder()),
                      ),
                    ),
                  ],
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
                await ref.read(sparePartsRepositoryProvider).createSparePart({
                  'part_number': partNumberController.text.trim(),
                  'name': nameController.text.trim(),
                  'category': categoryController.text.trim(),
                  'quantity_in_stock': int.tryParse(stockController.text) ?? 10,
                  'min_stock_level': int.tryParse(minStockController.text) ?? 3,
                  'storage_location': locationController.text.trim(),
                  'unit_cost': double.tryParse(costController.text) ?? 0.0,
                });
                ref.invalidate(sparePartsListProvider);
                if (context.mounted) {
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Spare component added to inventory!')),
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Failed to add part: $e')),
                  );
                }
              }
            },
            child: const Text('Save Component'),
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
    final partsAsync = ref.watch(sparePartsListProvider);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Row(
        children: [
          if (isDesktop)
            const SideNavigationDrawer(currentRoute: '/spare-parts'),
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
                              Text('Spare Parts Catalog', style: TextStyle(color: titleColor, fontSize: 22, fontWeight: FontWeight.w700)),
                              const SizedBox(height: 2),
                              Text('Inventory counts, reorder alerts & component mapping', style: TextStyle(color: subtitleColor, fontSize: 14)),
                            ],
                          ),
                          FilledButton.icon(
                            onPressed: () => _showAddPartModal(context),
                            icon: const Icon(Icons.add, size: 18),
                            label: const Text('Add Component'),
                            style: FilledButton.styleFrom(backgroundColor: AppColors.primary),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Search & Filter Bar
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _searchController,
                              onChanged: (_) => setState(() {}),
                              decoration: InputDecoration(
                                hintText: 'Search spare parts by name, PN, or location...',
                                prefixIcon: const Icon(Icons.search),
                                suffixIcon: _searchController.text.isNotEmpty
                                    ? IconButton(icon: const Icon(Icons.clear), onPressed: () => setState(() => _searchController.clear()))
                                    : null,
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          FilterChip(
                            label: const Text('Low Stock Only'),
                            selected: _lowStockOnly,
                            onSelected: (val) => setState(() => _lowStockOnly = val),
                            selectedColor: AppColors.statusCritical.withValues(alpha: 0.2),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      partsAsync.when(
                        data: (response) {
                          var parts = response.spareParts;
                          final q = _searchController.text.trim().toLowerCase();

                          if (q.isNotEmpty) {
                            parts = parts.where((p) =>
                              p.name.toLowerCase().contains(q) ||
                              p.partNumber.toLowerCase().contains(q) ||
                              (p.category != null && p.category!.toLowerCase().contains(q)) ||
                              (p.storageLocation != null && p.storageLocation!.toLowerCase().contains(q))
                            ).toList();
                          }

                          if (_lowStockOnly) {
                            parts = parts.where((p) => p.isLowStock).toList();
                          }

                          if (parts.isEmpty) {
                            return const Padding(
                              padding: EdgeInsets.all(40),
                              child: Center(
                                child: Text('No spare parts match your filters.', style: TextStyle(color: AppColors.steelGray)),
                              ),
                            );
                          }

                          return Column(
                            children: parts.map((item) => _itemCard(context, item, titleColor, subtitleColor)).toList(),
                          );
                        },
                        loading: () => const Center(child: CircularProgressIndicator(color: AppColors.primary)),
                        error: (e, _) => Center(child: Text('Error loading spare parts: $e')),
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
          Text('Spare Parts Inventory', style: TextStyle(color: titleColor, fontSize: 20, fontWeight: FontWeight.w700)),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.primary),
            onPressed: () => context.go('/knowledge/search'),
          ),
        ],
      ),
    );
  }

  Widget _itemCard(BuildContext context, SparePartModel item, Color titleColor, Color subtitleColor) {
    final bool isLow = item.isLowStock;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: (isLow ? AppColors.statusCritical : AppColors.primary).withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.extension_outlined,
                color: isLow ? AppColors.statusCritical : AppColors.primary,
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
                      Text(item.name, style: TextStyle(color: titleColor, fontSize: 16, fontWeight: FontWeight.w700)),
                      const SizedBox(width: 8),
                      Text('PN: ${item.partNumber}', style: const TextStyle(color: AppColors.primary, fontSize: 12, fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Category: ${item.category ?? "General"}  •  Location: ${item.storageLocation ?? "Warehouse Store"}  •  Unit Cost: \$${item.unitCost}',
                    style: TextStyle(color: subtitleColor, fontSize: 13),
                  ),
                ],
              ),
            ),

            // Stock adjustment buttons (+ / -)
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.remove_circle_outline, size: 20, color: AppColors.steelGray),
                  onPressed: () async {
                    if (item.quantityInStock > 0) {
                      await ref.read(sparePartsRepositoryProvider).updateSparePart(item.id, {
                        'quantity_in_stock': item.quantityInStock - 1,
                      });
                      ref.invalidate(sparePartsListProvider);
                    }
                  },
                ),
                Text(
                  '${item.quantityInStock} ${item.unitOfMeasure}',
                  style: TextStyle(color: titleColor, fontSize: 14, fontWeight: FontWeight.w700),
                ),
                IconButton(
                  icon: const Icon(Icons.add_circle_outline, size: 20, color: AppColors.primary),
                  onPressed: () async {
                    await ref.read(sparePartsRepositoryProvider).updateSparePart(item.id, {
                      'quantity_in_stock': item.quantityInStock + 1,
                    });
                    ref.invalidate(sparePartsListProvider);
                  },
                ),
              ],
            ),

            const SizedBox(width: 12),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: (isLow ? AppColors.statusCritical : AppColors.statusHealthy).withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                isLow ? 'Low Stock (${item.quantityInStock}/${item.minStockLevel})' : 'In Stock',
                style: TextStyle(
                  color: isLow ? AppColors.statusCritical : AppColors.statusHealthy,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
