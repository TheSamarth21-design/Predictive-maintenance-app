import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../machines/presentation/widgets/side_navigation_drawer.dart';
import '../../data/models/universal_search_model.dart';
import '../view_models/kb_view_model.dart';

final universalSearchProvider =
    NotifierProvider<UniversalSearchNotifier, AsyncValue<UniversalSearchResponseModel?>>(
  UniversalSearchNotifier.new,
);

class UniversalSearchNotifier extends Notifier<AsyncValue<UniversalSearchResponseModel?>> {
  @override
  AsyncValue<UniversalSearchResponseModel?> build() {
    return const AsyncValue.data(null);
  }

  Future<void> search(String query) async {
    if (query.trim().isEmpty) return;
    state = const AsyncValue.loading();
    try {
      final repo = ref.read(knowledgeRepoProvider);
      final res = await repo.universalSearch(query);
      state = AsyncValue.data(res);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

/// Google-like Universal Industrial Search Engine screen.
class AISearchScreen extends ConsumerStatefulWidget {
  const AISearchScreen({super.key});

  @override
  ConsumerState<AISearchScreen> createState() => _AISearchScreenState();
}

class _AISearchScreenState extends ConsumerState<AISearchScreen> {
  final _searchController = TextEditingController();
  final _focusNode = FocusNode();
  String _activeCategory = 'All';

  final _exampleQueries = [
    'Where is Machine CT07?',
    'What oil does CT07 use?',
    'Show maintenance history of CT07',
    'Where is the spare bearing?',
    'Show wiring diagram & SOP',
    'Previous breakdown reason for CT07?',
    'Who supplies hydraulic seal kit?',
    'Show shrinkage defect inspection report',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _performSearch() {
    final query = _searchController.text.trim();
    if (query.isEmpty) return;
    ref.read(universalSearchProvider.notifier).search(query);
  }

  @override
  Widget build(BuildContext context) {
    final searchAsync = ref.watch(universalSearchProvider);
    final isDesktop = MediaQuery.of(context).size.width >= 900;
    final titleColor = AppColors.titleColor(context);
    final subtitleColor = AppColors.subtitleColor(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Row(
        children: [
          if (isDesktop)
            const SideNavigationDrawer(currentRoute: '/knowledge'),
          Expanded(
            child: Column(
              children: [
                // ── Top Bar ─────────────────────────────────────────
                Container(
                  height: 64,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    color: AppColors.cardBg(context),
                    border: const Border(bottom: BorderSide(color: AppColors.divider, width: 1)),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.arrow_back_rounded, color: titleColor),
                        onPressed: () => context.go('/knowledge'),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.manage_search_rounded, color: AppColors.primary, size: 24),
                      const SizedBox(width: 10),
                      Text(
                        'Industrial Search Engine V2',
                        style: TextStyle(
                          color: titleColor,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),

                // ── Body ────────────────────────────────────────────
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      // Google-like Universal Search Bar
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _searchController,
                                  focusNode: _focusNode,
                                  decoration: InputDecoration(
                                    hintText: 'Search machines, documents, maintenance logs, spare parts, SOPs...',
                                    hintStyle: TextStyle(color: subtitleColor),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      borderSide: const BorderSide(color: AppColors.divider),
                                    ),
                                    prefixIcon: const Icon(Icons.search_rounded, color: AppColors.primary),
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                                  ),
                                  onSubmitted: (_) => _performSearch(),
                                ),
                              ),
                              const SizedBox(width: 12),
                              SizedBox(
                                height: 48,
                                child: ElevatedButton.icon(
                                  onPressed: searchAsync.isLoading ? null : _performSearch,
                                  icon: searchAsync.isLoading
                                      ? const SizedBox(
                                          width: 16,
                                          height: 16,
                                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                                        )
                                      : const Icon(Icons.auto_awesome),
                                  label: Text(searchAsync.isLoading ? 'Searching...' : 'Search Engine'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.primary,
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Search Results Section
                      searchAsync.when(
                        data: (response) {
                          if (response == null) {
                            return _buildExamples(titleColor);
                          }

                          final hasAnswer = response.aiAnswer != null && response.aiAnswer!.isNotEmpty;

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // AI Synthesized Search Answer
                              if (hasAnswer)
                                Card(
                                  color: AppColors.primary.withValues(alpha: 0.05),
                                  child: Padding(
                                    padding: const EdgeInsets.all(20),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        const Row(
                                          children: [
                                            Icon(Icons.auto_awesome, color: AppColors.primary, size: 20),
                                            SizedBox(width: 8),
                                            Text(
                                              'AI Industrial Synthesis',
                                              style: TextStyle(color: AppColors.primary, fontSize: 16, fontWeight: FontWeight.bold),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 8),
                                        SelectableText(
                                          response.aiAnswer!,
                                          style: TextStyle(color: titleColor, fontSize: 14, height: 1.5),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                              const SizedBox(height: 16),

                              // Filter Category Chips
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: [
                                    _catChip('All', response.totalMatches),
                                    _catChip('Machines', response.machines.length),
                                    _catChip('Documents', response.documents.length),
                                    _catChip('Maintenance', response.maintenance.length),
                                    _catChip('Spare Parts', response.spareParts.length),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 16),

                              // Render items based on active category filter
                              if (_activeCategory == 'All' || _activeCategory == 'Machines')
                                ...response.machines.map((m) => _buildResultTile(context, m, Icons.precision_manufacturing, AppColors.primary, () => context.go('/machines/${m.id}'))),

                              if (_activeCategory == 'All' || _activeCategory == 'Documents')
                                ...response.documents.map((d) => _buildResultTile(context, d, Icons.description, AppColors.statusHealthy, () => context.go('/knowledge/documents/${d.id}'))),

                              if (_activeCategory == 'All' || _activeCategory == 'Maintenance')
                                ...response.maintenance.map((maint) => _buildResultTile(context, maint, Icons.build, AppColors.statusWarning, () => context.go('/maintenance'))),

                              if (_activeCategory == 'All' || _activeCategory == 'Spare Parts')
                                ...response.spareParts.map((sp) => _buildResultTile(context, sp, Icons.extension, AppColors.statusCritical, () => context.go('/spare-parts'))),
                            ],
                          );
                        },
                        loading: () => const Padding(
                          padding: EdgeInsets.all(40),
                          child: Center(child: CircularProgressIndicator(color: AppColors.primary)),
                        ),
                        error: (e, _) => Card(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Text('Search Error: $e', style: const TextStyle(color: AppColors.statusCritical)),
                          ),
                        ),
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

  Widget _catChip(String label, int count) {
    final isSelected = _activeCategory == label;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text('$label ($count)'),
        selected: isSelected,
        onSelected: (_) => setState(() => _activeCategory = label),
        selectedColor: AppColors.primary,
        labelStyle: TextStyle(color: isSelected ? Colors.white : AppColors.slateGray, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildResultTile(BuildContext context, SearchResultItemModel item, IconData icon, Color color, VoidCallback onTap) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.12),
          child: Icon(icon, color: color, size: 20),
        ),
        title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (item.subtitle != null) Text(item.subtitle!, style: const TextStyle(color: AppColors.primary, fontSize: 12, fontWeight: FontWeight.w600)),
            if (item.description != null) Text(item.description!, style: const TextStyle(color: AppColors.steelGray, fontSize: 13), maxLines: 2, overflow: TextOverflow.ellipsis),
          ],
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.steelGray),
      ),
    );
  }

  Widget _buildExamples(Color titleColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Natural Language Factory Queries', style: TextStyle(color: titleColor, fontSize: 16, fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _exampleQueries.map((query) {
            return ActionChip(
              avatar: const Icon(Icons.auto_awesome, size: 16, color: AppColors.primary),
              label: Text(query, style: const TextStyle(fontSize: 13)),
              backgroundColor: AppColors.primary.withValues(alpha: 0.08),
              side: BorderSide.none,
              onPressed: () {
                _searchController.text = query;
                _performSearch();
              },
            );
          }).toList(),
        ),
      ],
    );
  }
}
