// lib/features/meetings/presentation/widgets/transcript_viewer.dart
import 'package:flutter/material.dart';

class TranscriptViewer extends StatefulWidget {
  final String transcript;
  final String? searchQuery;
  final Function(String)? onSearchChanged;

  const TranscriptViewer({
    super.key,
    required this.transcript,
    this.searchQuery,
    this.onSearchChanged,
  });

  @override
  State<TranscriptViewer> createState() => _TranscriptViewerState();
}

class _TranscriptViewerState extends State<TranscriptViewer> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  List<int> _searchMatches = [];
  int _currentMatchIndex = -1;

  @override
  void initState() {
    super.initState();
    if (widget.searchQuery != null) {
      _searchController.text = widget.searchQuery!;
      _performSearch(widget.searchQuery!);
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _performSearch(String query) {
    if (query.isEmpty) {
      setState(() {
        _searchMatches.clear();
        _currentMatchIndex = -1;
      });
      return;
    }

    final matches = <int>[];
    final lowerQuery = query.toLowerCase();
    final lowerTranscript = widget.transcript.toLowerCase();

    int index = lowerTranscript.indexOf(lowerQuery);
    while (index != -1) {
      matches.add(index);
      index = lowerTranscript.indexOf(lowerQuery, index + 1);
    }

    setState(() {
      _searchMatches = matches;
      _currentMatchIndex = matches.isNotEmpty ? 0 : -1;
    });

    if (matches.isNotEmpty) {
      _scrollToMatch(0);
    }
  }

  void _scrollToMatch(int matchIndex) {
    // Implementation would scroll to the specific match
    // This is simplified for the example
  }

  void _nextMatch() {
    if (_searchMatches.isEmpty) return;

    setState(() {
      _currentMatchIndex = (_currentMatchIndex + 1) % _searchMatches.length;
    });
    _scrollToMatch(_currentMatchIndex);
  }

  void _previousMatch() {
    if (_searchMatches.isEmpty) return;

    setState(() {
      _currentMatchIndex = _currentMatchIndex > 0
          ? _currentMatchIndex - 1
          : _searchMatches.length - 1;
    });
    _scrollToMatch(_currentMatchIndex);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildSearchBar(),
        Expanded(
          child: _buildTranscriptContent(),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search transcript...',
                prefixIcon: const Icon(Icons.search),
                isDense: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
              onChanged: (value) {
                _performSearch(value);
                widget.onSearchChanged?.call(value);
              },
            ),
          ),
          if (_searchMatches.isNotEmpty) ...[
            const SizedBox(width: 8),
            Text(
              '${_currentMatchIndex + 1}/${_searchMatches.length}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            IconButton(
              onPressed: _previousMatch,
              icon: const Icon(Icons.keyboard_arrow_up),
            ),
            IconButton(
              onPressed: _nextMatch,
              icon: const Icon(Icons.keyboard_arrow_down),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTranscriptContent() {
    return SingleChildScrollView(
      controller: _scrollController,
      padding: const EdgeInsets.all(16),
      child: _buildHighlightedText(),
    );
  }

  Widget _buildHighlightedText() {
    if (widget.searchQuery == null ||
        widget.searchQuery!.isEmpty ||
        _searchMatches.isEmpty) {
      return SelectableText(
        widget.transcript,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              height: 1.6,
            ),
      );
    }

    // Build text with highlights
    final spans = <TextSpan>[];
    int lastIndex = 0;

    for (int i = 0; i < _searchMatches.length; i++) {
      final matchIndex = _searchMatches[i];

      // Add text before match
      if (matchIndex > lastIndex) {
        spans.add(TextSpan(
          text: widget.transcript.substring(lastIndex, matchIndex),
        ));
      }

      // Add highlighted match
      final isCurrentMatch = i == _currentMatchIndex;
      spans.add(TextSpan(
        text: widget.transcript.substring(
          matchIndex,
          matchIndex + widget.searchQuery!.length,
        ),
        style: TextStyle(
          backgroundColor: isCurrentMatch
              ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.7)
              : Colors.yellow.withValues(alpha: 0.3),
          color: isCurrentMatch ? Colors.white : null,
        ),
      ));

      lastIndex = matchIndex + widget.searchQuery!.length;
    }

    // Add remaining text
    if (lastIndex < widget.transcript.length) {
      spans.add(TextSpan(
        text: widget.transcript.substring(lastIndex),
      ));
    }

    return SelectableText.rich(
      TextSpan(
        children: spans,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              height: 1.6,
            ),
      ),
    );
  }
}
