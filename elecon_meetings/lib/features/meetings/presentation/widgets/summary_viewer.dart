// lib/features/meetings/presentation/widgets/summary_viewer.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SummaryViewer extends StatelessWidget {
  final String summary;
  final VoidCallback? onShare;
  final VoidCallback? onExport;

  const SummaryViewer({
    super.key,
    required this.summary,
    this.onShare,
    this.onExport,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildHeader(context),
        Expanded(
          child: _buildContent(context),
        ),
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Row(
        children: [
          Icon(
            Icons.summarize,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: 8),
          Text(
            'AI Summary',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const Spacer(),
          IconButton(
            onPressed: () => _copyToClipboard(context),
            icon: const Icon(Icons.copy),
            tooltip: 'Copy to clipboard',
          ),
          if (onShare != null)
            IconButton(
              onPressed: onShare,
              icon: const Icon(Icons.share),
              tooltip: 'Share summary',
            ),
          if (onExport != null)
            IconButton(
              onPressed: onExport,
              icon: const Icon(Icons.download),
              tooltip: 'Export summary',
            ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: SelectableText(
        summary,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              height: 1.8,
            ),
      ),
    );
  }

  void _copyToClipboard(BuildContext context) {
    Clipboard.setData(ClipboardData(text: summary));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Summary copied to clipboard'),
        duration: Duration(seconds: 2),
      ),
    );
  }
}
