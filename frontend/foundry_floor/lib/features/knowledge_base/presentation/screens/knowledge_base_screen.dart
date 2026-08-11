import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../machines/presentation/widgets/side_navigation_drawer.dart';
import '../../data/models/kb_models.dart';
import '../view_models/kb_view_model.dart';

/// Main Knowledge Base Hub screen — shows stats, documents list, and quick actions.
class KnowledgeBaseScreen extends ConsumerWidget {
  const KnowledgeBaseScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final docsAsync = ref.watch(documentListProvider);
    final statsAsync = ref.watch(kbStatsProvider);
    final uploadState = ref.watch(uploadStateProvider);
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
                _topBar(context, ref, titleColor, subtitleColor),

                // ── Body ────────────────────────────────────────────
                Expanded(
                  child: RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: () async {
                      ref.invalidate(documentListProvider);
                      ref.invalidate(kbStatsProvider);
                    },
                    child: ListView(
                      padding: const EdgeInsets.all(20),
                      children: [
                        // ── Upload Status Banner ──────────────────────
                        if (uploadState.status != UploadStatus.idle)
                          _uploadBanner(context, uploadState),

                        // ── Stats Cards ──────────────────────────────
                        statsAsync.when(
                          data: (stats) => _statsRow(context, stats),
                          loading: () => const SizedBox(
                            height: 100,
                            child: Center(
                              child: CircularProgressIndicator(
                                  color: AppColors.primary),
                            ),
                          ),
                          error: (_, __) => _statsRow(
                            context,
                            KBStats(
                                totalDocuments: 0,
                                completed: 0,
                                processing: 0,
                                failed: 0,
                                categories: {}),
                          ),
                        ),

                        const SizedBox(height: 24),

                        // ── Quick Actions ─────────────────────────────
                        Row(
                          children: [
                            Text(
                              'Quick Actions',
                              style: TextStyle(
                                color: titleColor,
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                                child: _quickAction(
                              context,
                              icon: Icons.search_rounded,
                              label: 'AI Search',
                              subtitle: 'Search documents with AI',
                              color: AppColors.primary,
                              onTap: () => context.go('/knowledge/search'),
                            )),
                            const SizedBox(width: 12),
                            Expanded(
                                child: _quickAction(
                              context,
                              icon: Icons.chat_rounded,
                              label: 'AI Chat',
                              subtitle: 'Ask manufacturing questions',
                              color: AppColors.statusHealthy,
                              onTap: () => context.go('/knowledge/chat'),
                            )),
                            const SizedBox(width: 12),
                            Expanded(
                                child: _quickAction(
                              context,
                              icon: Icons.upload_file_rounded,
                              label: 'Upload Document',
                              subtitle: 'Add to knowledge base',
                              color: AppColors.statusMaintenance,
                              onTap: () =>
                                  ref.read(uploadStateProvider.notifier).pickAndUpload(),
                            )),
                          ],
                        ),

                        const SizedBox(height: 24),

                        // ── Documents Table ───────────────────────────
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Uploaded Documents',
                              style: TextStyle(
                                color: titleColor,
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              docsAsync.value != null
                                  ? '${docsAsync.value!.length} documents'
                                  : '',
                              style: TextStyle(
                                  color: subtitleColor, fontSize: 13),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        docsAsync.when(
                          data: (docs) => docs.isEmpty
                              ? _emptyState(context, ref)
                              : _documentsList(context, ref, docs),
                          loading: () => const SizedBox(
                            height: 200,
                            child: Center(
                              child: CircularProgressIndicator(
                                  color: AppColors.primary),
                            ),
                          ),
                          error: (e, _) => _errorState(context, ref, e),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () =>
            ref.read(uploadStateProvider.notifier).pickAndUpload(),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.upload_file_rounded, size: 20),
        label: const Text('Upload Document'),
      ),
    );
  }

  // ── Top Bar ──────────────────────────────────────────────────────────────

  Widget _topBar(
      BuildContext context, WidgetRef ref, Color titleColor, Color subtitleColor) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: AppColors.cardBg(context),
        border: const Border(
            bottom: BorderSide(color: AppColors.divider, width: 1)),
      ),
      child: Row(
        children: [
          const Icon(Icons.auto_awesome, color: AppColors.primary, size: 24),
          const SizedBox(width: 10),
          Text(
            'AI Knowledge Base',
            style: TextStyle(
              color: titleColor,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const Spacer(),
          // Search shortcut
          InkWell(
            onTap: () => context.go('/knowledge/search'),
            borderRadius: BorderRadius.circular(8),
            child: Container(
              width: 280,
              height: 38,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: AppColors.lightGray,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(Icons.search, size: 18, color: subtitleColor),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Search knowledge base...',
                      style: TextStyle(color: subtitleColor, fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          IconButton(
            icon: const Icon(Icons.chat_rounded, color: AppColors.primary),
            tooltip: 'AI Chat Assistant',
            onPressed: () => context.go('/knowledge/chat'),
          ),
        ],
      ),
    );
  }

  // ── Upload Banner ────────────────────────────────────────────────────────

  Widget _uploadBanner(BuildContext context, UploadState uploadState) {
    Color bgColor;
    IconData icon;
    String message;

    switch (uploadState.status) {
      case UploadStatus.picking:
        bgColor = AppColors.primary.withValues(alpha: 0.1);
        icon = Icons.file_open_rounded;
        message = 'Selecting file...';
      case UploadStatus.uploading:
        bgColor = AppColors.primary.withValues(alpha: 0.1);
        icon = Icons.cloud_upload_rounded;
        message = 'Uploading ${uploadState.fileName ?? "file"}...';
      case UploadStatus.processing:
        bgColor = AppColors.statusMaintenance.withValues(alpha: 0.1);
        icon = Icons.auto_awesome;
        message =
            'AI is analyzing ${uploadState.fileName ?? "file"}... This may take a moment.';
      case UploadStatus.completed:
        bgColor = AppColors.statusHealthy.withValues(alpha: 0.1);
        icon = Icons.check_circle_rounded;
        message =
            '✅ ${uploadState.fileName ?? "File"} uploaded and analyzed successfully!';
      case UploadStatus.error:
        bgColor = AppColors.statusCritical.withValues(alpha: 0.1);
        icon = Icons.error_rounded;
        message = '❌ Upload failed: ${uploadState.errorMessage ?? "Unknown error"}';
      default:
        return const SizedBox.shrink();
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          if (uploadState.status == UploadStatus.processing ||
              uploadState.status == UploadStatus.uploading)
            const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          else
            Icon(icon, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(message,
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
          ),
        ],
      ),
    );
  }

  // ── Stats Row ────────────────────────────────────────────────────────────

  Widget _statsRow(BuildContext context, KBStats stats) {
    final titleColor = AppColors.titleColor(context);
    final subtitleColor = AppColors.subtitleColor(context);

    return Row(
      children: [
        Expanded(
          child: _statCard(
            context,
            title: 'Total Documents',
            value: '${stats.totalDocuments}',
            icon: Icons.description_rounded,
            color: AppColors.primary,
            titleColor: titleColor,
            subtitleColor: subtitleColor,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _statCard(
            context,
            title: 'Analyzed',
            value: '${stats.completed}',
            icon: Icons.check_circle_rounded,
            color: AppColors.statusHealthy,
            titleColor: titleColor,
            subtitleColor: subtitleColor,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _statCard(
            context,
            title: 'Processing',
            value: '${stats.processing}',
            icon: Icons.hourglass_top_rounded,
            color: AppColors.statusMaintenance,
            titleColor: titleColor,
            subtitleColor: subtitleColor,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _statCard(
            context,
            title: 'Categories',
            value: '${stats.categories.length}',
            icon: Icons.category_rounded,
            color: AppColors.steelGray,
            titleColor: titleColor,
            subtitleColor: subtitleColor,
          ),
        ),
      ],
    );
  }

  Widget _statCard(
    BuildContext context, {
    required String title,
    required String value,
    required IconData icon,
    required Color color,
    required Color titleColor,
    required Color subtitleColor,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 14),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                      color: titleColor,
                      fontSize: 22,
                      fontWeight: FontWeight.w700),
                ),
                Text(
                  title,
                  style: TextStyle(color: subtitleColor, fontSize: 12),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ── Quick Action Card ────────────────────────────────────────────────────

  Widget _quickAction(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 22),
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      color: AppColors.titleColor(context),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: AppColors.subtitleColor(context),
                      fontSize: 11,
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

  // ── Documents List ───────────────────────────────────────────────────────

  Widget _documentsList(
      BuildContext context, WidgetRef ref, List<KBDocument> docs) {
    final titleColor = AppColors.titleColor(context);
    final subtitleColor = AppColors.subtitleColor(context);

    return Card(
      child: Column(
        children: [
          // Table header
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              border: Border(
                  bottom: BorderSide(color: AppColors.divider, width: 1)),
            ),
            child: Row(
              children: [
                Expanded(
                    flex: 3,
                    child: Text('Document',
                        style: TextStyle(
                            color: subtitleColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w600))),
                Expanded(
                    flex: 2,
                    child: Text('Category',
                        style: TextStyle(
                            color: subtitleColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w600))),
                Expanded(
                    flex: 1,
                    child: Text('Size',
                        style: TextStyle(
                            color: subtitleColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w600))),
                Expanded(
                    flex: 1,
                    child: Text('Status',
                        style: TextStyle(
                            color: subtitleColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w600))),
                const SizedBox(width: 60),
              ],
            ),
          ),

          // Document rows
          ...docs.map((doc) => InkWell(
                onTap: () => context.go('/knowledge/documents/${doc.id}'),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 14),
                  decoration: const BoxDecoration(
                    border: Border(
                        bottom:
                            BorderSide(color: AppColors.divider, width: 0.5)),
                  ),
                  child: Row(
                    children: [
                      // Filename with icon
                      Expanded(
                        flex: 3,
                        child: Row(
                          children: [
                            _fileIcon(doc.fileType),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    doc.filename,
                                    style: TextStyle(
                                      color: titleColor,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Text(
                                    doc.fileType.toUpperCase(),
                                    style: TextStyle(
                                        color: subtitleColor, fontSize: 11),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Category
                      Expanded(
                        flex: 2,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            doc.documentCategory,
                            style: const TextStyle(
                              color: AppColors.primary,
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),

                      // Size
                      Expanded(
                        flex: 1,
                        child: Text(
                          doc.fileSizeFormatted,
                          style:
                              TextStyle(color: subtitleColor, fontSize: 12),
                        ),
                      ),

                      // Status
                      Expanded(
                        flex: 1,
                        child: _statusBadge(doc.processingStatus),
                      ),

                      // Actions
                      SizedBox(
                        width: 60,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            IconButton(
                              icon: Icon(Icons.delete_outline,
                                  color: subtitleColor, size: 18),
                              onPressed: () => _confirmDelete(
                                  context, ref, doc),
                              tooltip: 'Delete',
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              )),
        ],
      ),
    );
  }

  Widget _fileIcon(String fileType) {
    IconData icon;
    Color color;

    switch (fileType) {
      case 'pdf':
        icon = Icons.picture_as_pdf_rounded;
        color = Colors.red;
      case 'docx' || 'doc':
        icon = Icons.article_rounded;
        color = Colors.blue;
      case 'xlsx' || 'xls' || 'csv':
        icon = Icons.table_chart_rounded;
        color = Colors.green;
      case 'pptx' || 'ppt':
        icon = Icons.slideshow_rounded;
        color = Colors.orange;
      case 'image':
        icon = Icons.image_rounded;
        color = Colors.purple;
      case 'text':
        icon = Icons.text_snippet_rounded;
        color = Colors.teal;
      default:
        icon = Icons.insert_drive_file_rounded;
        color = AppColors.steelGray;
    }

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, color: color, size: 18),
    );
  }

  Widget _statusBadge(String status) {
    Color color;
    String label;

    switch (status) {
      case 'completed':
        color = AppColors.statusHealthy;
        label = 'Analyzed';
      case 'processing':
        color = AppColors.statusMaintenance;
        label = 'Processing';
      case 'failed':
        color = AppColors.statusCritical;
        label = 'Failed';
      default:
        color = AppColors.steelGray;
        label = 'Pending';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(
            color: color, fontSize: 11, fontWeight: FontWeight.w600),
      ),
    );
  }

  // ── Empty State ──────────────────────────────────────────────────────────

  Widget _emptyState(BuildContext context, WidgetRef ref) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(48),
        child: Column(
          children: [
            const Icon(Icons.cloud_upload_rounded,
                size: 64, color: AppColors.lightGray),
            const SizedBox(height: 16),
            Text(
              'No documents uploaded yet',
              style: TextStyle(
                color: AppColors.titleColor(context),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Upload manufacturing documents to build your AI knowledge base.\nSupported: PDF, DOCX, XLSX, CSV, PPTX, TXT, Images',
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: AppColors.subtitleColor(context), fontSize: 13),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () =>
                  ref.read(uploadStateProvider.notifier).pickAndUpload(),
              icon: const Icon(Icons.upload_file_rounded),
              label: const Text('Upload Your First Document'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Error State ──────────────────────────────────────────────────────────

  Widget _errorState(BuildContext context, WidgetRef ref, Object error) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            const Icon(Icons.error_outline,
                size: 48, color: AppColors.statusCritical),
            const SizedBox(height: 12),
            Text('Failed to load documents: $error',
                style: const TextStyle(fontSize: 13)),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => ref.invalidate(documentListProvider),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  // ── Delete Confirmation ──────────────────────────────────────────────────

  void _confirmDelete(BuildContext context, WidgetRef ref, KBDocument doc) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Document'),
        content: Text(
            'Are you sure you want to delete "${doc.filename}"?\nThis will also remove it from the AI knowledge base.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              ref
                  .read(documentListProvider.notifier)
                  .deleteDocument(doc.id);
              ref.invalidate(kbStatsProvider);
            },
            style: TextButton.styleFrom(
                foregroundColor: AppColors.statusCritical),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
