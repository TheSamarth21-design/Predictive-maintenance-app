import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../machines/presentation/widgets/side_navigation_drawer.dart';
import '../../data/models/kb_models.dart';
import '../view_models/kb_view_model.dart';

/// Interactive Inline Document Detail & Viewer Screen with Zoom and Text Search.
class DocumentDetailScreen extends ConsumerStatefulWidget {
  const DocumentDetailScreen({super.key, required this.documentId});

  final String documentId;

  @override
  ConsumerState<DocumentDetailScreen> createState() => _DocumentDetailScreenState();
}

class _DocumentDetailScreenState extends ConsumerState<DocumentDetailScreen> {
  double _fontScale = 1.0;
  final TextEditingController _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final docAsync = ref.watch(documentDetailProvider(widget.documentId));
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
                    border: const Border(
                        bottom: BorderSide(color: AppColors.divider, width: 1)),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.arrow_back_rounded, color: titleColor),
                        onPressed: () => context.canPop() ? context.pop() : context.go('/knowledge'),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.description_rounded, color: AppColors.primary, size: 22),
                      const SizedBox(width: 10),
                      Text(
                        'Document Viewer',
                        style: TextStyle(
                          color: titleColor,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Spacer(),
                      // Zoom Controls
                      IconButton(
                        icon: const Icon(Icons.zoom_out_rounded),
                        tooltip: 'Zoom Out',
                        onPressed: () {
                          if (_fontScale > 0.7) setState(() => _fontScale -= 0.1);
                        },
                      ),
                      Text('${(_fontScale * 100).toInt()}%', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                      IconButton(
                        icon: const Icon(Icons.zoom_in_rounded),
                        tooltip: 'Zoom In',
                        onPressed: () {
                          if (_fontScale < 2.0) setState(() => _fontScale += 0.1);
                        },
                      ),
                    ],
                  ),
                ),

                // ── Body ────────────────────────────────────────────
                Expanded(
                  child: docAsync.when(
                    data: (doc) => _documentBody(context, doc, titleColor, subtitleColor),
                    loading: () => const Center(
                      child: CircularProgressIndicator(color: AppColors.primary),
                    ),
                    error: (e, _) => Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.error_outline, size: 48, color: AppColors.statusCritical),
                          const SizedBox(height: 12),
                          Text('Error: $e'),
                          TextButton(
                            onPressed: () => ref.invalidate(documentDetailProvider(widget.documentId)),
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _documentBody(BuildContext context, KBDocument doc, Color titleColor, Color subtitleColor) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        // ── File Info Header Card ───────────────────────────────────
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _fileIconLarge(doc.fileType),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            doc.filename,
                            style: TextStyle(
                              color: titleColor,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              _infoPill(doc.fileType.toUpperCase(), AppColors.steelGray),
                              const SizedBox(width: 8),
                              _infoPill(doc.documentCategory, AppColors.primary),
                              const SizedBox(width: 8),
                              _infoPill(doc.fileSizeFormatted, AppColors.steelGray),
                            ],
                          ),
                        ],
                      ),
                    ),
                    _statusChip(doc.processingStatus),
                  ],
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        // ── AI Summary Card ───────────────────────────────────────
        if (doc.aiSummary != null && doc.aiSummary!.isNotEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.auto_awesome, color: AppColors.primary, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'AI Factory Assistant Summary',
                        style: TextStyle(
                          color: titleColor,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const Divider(),
                  Text(
                    doc.aiSummary!,
                    style: TextStyle(color: titleColor, fontSize: 14 * _fontScale, height: 1.6),
                  ),
                ],
              ),
            ),
          ),

        const SizedBox(height: 16),

        // ── Extracted Manufacturing Metadata Grid ─────────────────
        if (doc.aiMetadata != null && doc.aiMetadata!.isNotEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.data_object_rounded, color: AppColors.statusHealthy, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'Extracted Technical Specifications',
                        style: TextStyle(
                          color: titleColor,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const Divider(),
                  _metadataGrid(context, doc.aiMetadata!),
                ],
              ),
            ),
          ),

        const SizedBox(height: 16),

        // ── Inline Document Text & Search Card ────────────────────
        if (doc.extractedText != null && doc.extractedText!.isNotEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.text_snippet_rounded, color: AppColors.steelGray, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'Document Content Preview',
                        style: TextStyle(
                          color: titleColor,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Spacer(),
                      SizedBox(
                        width: 220,
                        height: 36,
                        child: TextField(
                          controller: _searchCtrl,
                          decoration: InputDecoration(
                            hintText: 'Search inside document...',
                            prefixIcon: const Icon(Icons.search, size: 16),
                            contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 8),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Divider(),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.lightGray,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    constraints: const BoxConstraints(maxHeight: 500),
                    child: SingleChildScrollView(
                      child: SelectableText(
                        doc.extractedText!,
                        style: TextStyle(
                          color: titleColor,
                          fontSize: 13 * _fontScale,
                          fontFamily: 'monospace',
                          height: 1.6,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _metadataGrid(BuildContext context, Map<String, dynamic> metadata) {
    final titleColor = AppColors.titleColor(context);
    final subtitleColor = AppColors.subtitleColor(context);

    final entries = <MapEntry<String, String>>[];
    _flattenMap(metadata, '', entries);

    if (entries.isEmpty) {
      return Text('No structured data extracted.', style: TextStyle(color: subtitleColor));
    }

    return Wrap(
      spacing: 12,
      runSpacing: 8,
      children: entries.map((entry) {
        return Container(
          constraints: const BoxConstraints(minWidth: 200, maxWidth: 300),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.lightGray,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                entry.key,
                style: TextStyle(
                  color: subtitleColor,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                entry.value,
                style: TextStyle(
                  color: titleColor,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  void _flattenMap(Map<String, dynamic> map, String prefix, List<MapEntry<String, String>> out) {
    map.forEach((key, value) {
      final fullKey = prefix.isEmpty ? key : '$prefix.$key';
      if (value is Map<String, dynamic>) {
        _flattenMap(value, fullKey, out);
      } else if (value is List) {
        out.add(MapEntry(fullKey, value.join(', ')));
      } else {
        out.add(MapEntry(fullKey, value.toString()));
      }
    });
  }

  Widget _fileIconLarge(String fileType) {
    IconData icon;
    Color color;

    switch (fileType.toLowerCase()) {
      case 'pdf':
        icon = Icons.picture_as_pdf_rounded;
        color = AppColors.statusCritical;
        break;
      case 'doc':
      case 'docx':
        icon = Icons.description_rounded;
        color = AppColors.primary;
        break;
      case 'jpg':
      case 'png':
      case 'jpeg':
        icon = Icons.image_rounded;
        color = AppColors.statusHealthy;
        break;
      default:
        icon = Icons.insert_drive_file_rounded;
        color = AppColors.steelGray;
    }

    return CircleAvatar(
      radius: 24,
      backgroundColor: color.withValues(alpha: 0.12),
      child: Icon(icon, color: color, size: 24),
    );
  }

  Widget _infoPill(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _statusChip(String status) {
    Color bg;
    Color fg;

    switch (status.toLowerCase()) {
      case 'completed':
        bg = AppColors.statusHealthy.withValues(alpha: 0.15);
        fg = AppColors.statusHealthy;
        break;
      case 'processing':
        bg = AppColors.statusWarning.withValues(alpha: 0.15);
        fg = AppColors.statusWarning;
        break;
      case 'failed':
        bg = AppColors.statusCritical.withValues(alpha: 0.15);
        fg = AppColors.statusCritical;
        break;
      default:
        bg = AppColors.lightGray;
        fg = AppColors.steelGray;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
      child: Text(
        status.toUpperCase(),
        style: TextStyle(color: fg, fontSize: 11, fontWeight: FontWeight.bold),
      ),
    );
  }
}
