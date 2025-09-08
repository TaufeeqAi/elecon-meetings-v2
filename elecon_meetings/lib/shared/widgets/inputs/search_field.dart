// lib/shared/widgets/inputs/search_field.dart
import 'package:elecon_meetings/core/constant/durations.dart';
import 'package:flutter/material.dart';

class SearchField extends StatefulWidget {
  final String? hint;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onClear;
  final TextEditingController? controller;
  final bool autofocus;
  final Duration debounceDelay;

  const SearchField({
    super.key,
    this.hint = 'Search...',
    this.onChanged,
    this.onClear,
    this.controller,
    this.autofocus = false,
    this.debounceDelay = AppDurations.searchDelay,
  });

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  late TextEditingController _controller;
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _hasText = _controller.text.isNotEmpty;
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _handleTextChange(String value) {
    final hasText = value.isNotEmpty;
    if (_hasText != hasText) {
      setState(() {
        _hasText = hasText;
      });
    }

    widget.onChanged?.call(value);
  }

  void _clearSearch() {
    _controller.clear();
    setState(() {
      _hasText = false;
    });
    widget.onClear?.call();
    widget.onChanged?.call('');
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: _controller,
      autofocus: widget.autofocus,
      decoration: InputDecoration(
        hintText: widget.hint,
        prefixIcon: const Icon(Icons.search),
        suffixIcon: _hasText
            ? IconButton(icon: const Icon(Icons.clear), onPressed: _clearSearch)
            : null,
      ),
      onChanged: _handleTextChange,
    );
  }
}
