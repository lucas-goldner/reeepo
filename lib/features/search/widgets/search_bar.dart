import 'package:flutter/material.dart';
import 'package:reeepo/core/extensions/ctx_ex.dart';
import 'package:reeepo/core/widgets/dimensions.dart';

class Searchbar extends StatefulWidget {
  final String hintText;
  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;

  const Searchbar({
    super.key,
    required this.hintText,
    this.onChanged,
    this.controller,
  });

  @override
  State<Searchbar> createState() => _SearchbarState();
}

class _SearchbarState extends State<Searchbar> {
  late TextEditingController _controller;
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _onTextChanged() {
    setState(() {
      _hasText = _controller.text.isNotEmpty;
    });
    widget.onChanged?.call(_controller.text);
  }

  void _clearText() {
    _controller.clear();
    widget.onChanged?.call('');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Sizes.size48,
      decoration: BoxDecoration(
        color: context.colorScheme.surface,
        borderRadius: BorderRadius.circular(Sizes.size12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            offset: Offset(Sizes.size0, Sizes.size4),
            blurRadius: Sizes.size32,
            spreadRadius: Sizes.size0,
          ),
        ],
      ),
      child: Row(
        children: [
          Spacings.hBox16,
          Icon(
            Icons.search,
            color: context.colorScheme.secondary,
            size: Sizes.size20,
          ),
          Spacings.hBox12,
          Expanded(
            child: TextField(
              controller: _controller,
              style: context.textTheme.bodyMedium.copyWith(
                color: context.colorScheme.onSurface,
              ),
              decoration: InputDecoration(
                hintText: widget.hintText,
                hintStyle: context.textTheme.bodyMedium.copyWith(
                  color: context.colorScheme.secondary,
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          if (_hasText)
            GestureDetector(
              onTap: _clearText,
              child: Padding(
                padding: EdgeInsets.only(right: Sizes.size16),
                child: Icon(
                  Icons.close,
                  color: context.colorScheme.secondary,
                  size: Sizes.size20,
                ),
              ),
            )
          else
            Spacings.hBox16,
        ],
      ),
    );
  }
}
