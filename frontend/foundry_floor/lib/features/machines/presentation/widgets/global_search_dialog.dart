import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../knowledge_base/data/models/kb_models.dart';
import '../../../knowledge_base/presentation/view_models/kb_view_model.dart';

class GlobalSearchResult {
  final String title;
  final String subtitle;
  final String
  category; // 'AI Knowledge', 'Machines', 'Spare Parts', 'Maintenance', 'Breakdowns', 'Users'
  final IconData icon;
  final Color color;
  final String route;
  final String? matchedText;
  final String? documentId;

  GlobalSearchResult({
    required this.title,
    required this.subtitle,
    required this.category,
    required this.icon,
    required this.color,
    required this.route,
    this.matchedText,
    this.documentId,
  });
}

/// Universal AI & Plant-Wide Search Dialog Overlay.
/// Searches Machines, Spare Parts, Maintenance, Breakdowns, and performs
/// AI RAG semantic search across all uploaded documents & manuals!
class GlobalSearchDialog extends ConsumerStatefulWidget {
  const GlobalSearchDialog({super.key, this.initialQuery = ''});

  final String initialQuery;

  @override
  ConsumerState<GlobalSearchDialog> createState() => _GlobalSearchDialogState();
}

class _GlobalSearchDialogState extends ConsumerState<GlobalSearchDialog> {
  late TextEditingController _controller;
  String _query = '';
  Timer? _debounceTimer;

  bool _isAISearching = false;
  SearchResponse? _aiSearchResponse;

  static final List<GlobalSearchResult> _plantData = [
    // Machines
    GlobalSearchResult(
      title: 'Furnace-01',
      subtitle: 'Foundry Area • Line 1 (Induction Crucible Furnace)',
      category: 'Machines',
      icon: Icons.local_fire_department_outlined,
      color: AppColors.primary,
      route: '/machines',
    ),
    GlobalSearchResult(
      title: 'CNC Machine-05',
      subtitle: 'Machine Shop • Line 2 (3-Axis Milling Center)',
      category: 'Machines',
      icon: Icons.precision_manufacturing_outlined,
      color: AppColors.primary,
      route: '/machines',
    ),
    GlobalSearchResult(
      title: 'Lathe-03',
      subtitle: 'Machine Shop • Line 1 (Heavy Duty Turning Lathe)',
      category: 'Machines',
      icon: Icons.precision_manufacturing_outlined,
      color: AppColors.primary,
      route: '/machines',
    ),
    GlobalSearchResult(
      title: 'Sand Mixer Alpha',
      subtitle: 'Bay 2, Building A (Intensive Sand Mixer)',
      category: 'Machines',
      icon: Icons.blur_on_rounded,
      color: AppColors.primary,
      route: '/machines',
    ),

    // Spare Parts
    GlobalSearchResult(
      title: 'Heating Element 15kW',
      subtitle: 'Electrical & Thermal • Stock: 4 units (Used in Furnace-01)',
      category: 'Spare Parts',
      icon: Icons.inventory_2_outlined,
      color: AppColors.statusMaintenance,
      route: '/spare-parts',
    ),
    GlobalSearchResult(
      title: 'Bearing 6205-2RS',
      subtitle:
          'Mechanical • Stock: 14 units (Used in Furnace-01 / CNC Machine-05)',
      category: 'Spare Parts',
      icon: Icons.inventory_2_outlined,
      color: AppColors.statusHealthy,
      route: '/spare-parts',
    ),
    GlobalSearchResult(
      title: 'Hydraulic Seal Kit B-40',
      subtitle: 'Hydraulics • Stock: 2 units (Low Stock Warning)',
      category: 'Spare Parts',
      icon: Icons.inventory_2_outlined,
      color: AppColors.statusWarning,
      route: '/spare-parts',
    ),

    // Maintenance
    GlobalSearchResult(
      title: 'Preventive Maintenance - Furnace-01',
      subtitle: 'Technician: Ramesh Patel • Cost: ₹ 4,500 (Completed)',
      category: 'Maintenance',
      icon: Icons.build_outlined,
      color: AppColors.statusHealthy,
      route: '/maintenance',
    ),

    // Breakdowns
    GlobalSearchResult(
      title: 'Spindle Motor Overheating & High Vibration',
      subtitle: 'Lathe-03 • Machine Shop Line 1 (Critical - Under Repair)',
      category: 'Breakdowns',
      icon: Icons.warning_amber_rounded,
      color: AppColors.statusCritical,
      route: '/breakdown',
    ),

    // Users
    GlobalSearchResult(
      title: 'Rajesh Kumar',
      subtitle: 'Plant Administrator • rajesh.kumar@castcare.io',
      category: 'Users',
      icon: Icons.person_outline_rounded,
      color: AppColors.primary,
      route: '/users',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _query = widget.initialQuery;
    _controller = TextEditingController(text: widget.initialQuery);
    if (_query.trim().isNotEmpty) {
      _performAISearch(_query.trim());
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _debounceTimer?.cancel();
    super.dispose();
  }

  void _onQueryChanged(String val) {
    setState(() => _query = val);
    _debounceTimer?.cancel();
    if (val.trim().length >= 2) {
      _debounceTimer = Timer(const Duration(milliseconds: 600), () {
        _performAISearch(val.trim());
      });
    } else {
      setState(() {
        _aiSearchResponse = null;
        _isAISearching = false;
      });
    }
  }

  Future<void> _performAISearch(String query) async {
    if (query.trim().isEmpty) return;
    setState(() => _isAISearching = true);

    try {
      final repo = ref.read(knowledgeRepoProvider);
      final res = await repo.search(query.trim(), topK: 3);
      if (mounted) {
        setState(() {
          _aiSearchResponse = res;
          _isAISearching = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isAISearching = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final titleColor = AppColors.titleColor(context);
    final subtitleColor = AppColors.subtitleColor(context);

    // Combine static plant items and dynamic AI document items
    final List<GlobalSearchResult> filteredPlantItems = _plantData.where((
      item,
    ) {
      if (_query.trim().isEmpty) return true;
      final q = _query.toLowerCase();
      return item.title.toLowerCase().contains(q) ||
          item.subtitle.toLowerCase().contains(q) ||
          item.category.toLowerCase().contains(q);
    }).toList();

    // Convert AI document search hits into result cards
    final List<GlobalSearchResult> aiDocItems = [];
    if (_aiSearchResponse != null && _aiSearchResponse!.results.isNotEmpty) {
      for (final r in _aiSearchResponse!.results) {
        aiDocItems.add(
          GlobalSearchResult(
            title: r.filename,
            subtitle:
                '${r.documentCategory} • Relevance: ${r.relevancePercent}',
            category: 'AI Document',
            icon: Icons.auto_awesome,
            color: AppColors.primary,
            route: '/knowledge/documents/${r.documentId}',
            matchedText: r.matchedText,
            documentId: r.documentId,
          ),
        );
      }
    }

    final allResults = [...aiDocItems, ...filteredPlantItems];

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      backgroundColor: AppColors.cardBg(context),
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      child: SizedBox(
        width: 680,
        height: 600,
        child: Column(
          children: [
            // Search Input Header Bar
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      autofocus: true,
                      onChanged: _onQueryChanged,
                      onSubmitted: (q) => _performAISearch(q),
                      decoration: InputDecoration(
                        hintText:
                            'Universal AI Search (e.g. Porosity defect, Furnace-01, Ramesh, Bearing)...',
                        hintStyle: TextStyle(
                          color: subtitleColor,
                          fontSize: 13,
                        ),
                        prefixIcon: const Icon(
                          Icons.auto_awesome,
                          color: AppColors.primary,
                        ),
                        suffixIcon: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (_isAISearching)
                              const Padding(
                                padding: EdgeInsets.only(right: 8),
                                child: SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                            if (_query.isNotEmpty)
                              IconButton(
                                icon: const Icon(Icons.clear, size: 18),
                                onPressed: () {
                                  _controller.clear();
                                  _onQueryChanged('');
                                },
                              ),
                          ],
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),

            // AI Synthesized Answer Box (if present)
            if (_aiSearchResponse != null &&
                _aiSearchResponse!.aiAnswer.isNotEmpty &&
                !_aiSearchResponse!.aiAnswer.contains(
                  'No relevant documents found',
                )) ...[
              Container(
                width: double.infinity,
                margin: const EdgeInsets.all(12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.2),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.auto_awesome,
                          color: AppColors.primary,
                          size: 16,
                        ),
                        SizedBox(width: 6),
                        Text(
                          'AI Synthesized Answer',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    SelectableText(
                      _aiSearchResponse!.aiAnswer,
                      style: TextStyle(
                        color: titleColor,
                        fontSize: 12,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],

            // Results List
            Expanded(
              child: allResults.isEmpty && !_isAISearching
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.search_off_rounded,
                            size: 44,
                            color: AppColors.steelGray,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'No results matching "$_query"',
                            style: TextStyle(
                              color: subtitleColor,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: allResults.length,
                      itemBuilder: (context, index) {
                        final item = allResults[index];
                        final isAIDoc = item.category == 'AI Document';

                        return Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            leading: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: item.color.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                item.icon,
                                color: item.color,
                                size: 20,
                              ),
                            ),
                            title: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    item.title,
                                    style: TextStyle(
                                      color: titleColor,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: item.color.withValues(alpha: 0.15),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    item.category,
                                    style: TextStyle(
                                      color: item.color,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 2),
                                Text(
                                  item.subtitle,
                                  style: TextStyle(
                                    color: subtitleColor,
                                    fontSize: 12,
                                  ),
                                ),
                                if (isAIDoc && item.matchedText != null) ...[
                                  const SizedBox(height: 4),
                                  Text(
                                    item.matchedText!,
                                    style: TextStyle(
                                      color: titleColor.withValues(alpha: 0.8),
                                      fontSize: 11,
                                      fontStyle: FontStyle.italic,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ],
                            ),
                            trailing: const Icon(
                              Icons.arrow_forward_ios_rounded,
                              size: 14,
                              color: AppColors.steelGray,
                            ),
                            onTap: () {
                              Navigator.pop(context);
                              context.go(item.route);
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
