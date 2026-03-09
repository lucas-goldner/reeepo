import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:reeepo/core/constants.dart';
import 'package:reeepo/core/extensions/ctx_ex.dart';
import 'package:reeepo/core/widgets/dimensions.dart';

class Searchbar extends HookWidget {
  const Searchbar({
    required this.hintText,
    super.key,
    this.onChanged,
    this.onSubmitted,
    this.controller,
  });

  final String hintText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    final hasText = useState(false);
    final textController = controller ?? useTextEditingController();

    useEffect(() {
      void onTextChanged() {
        hasText.value = textController.text.isNotEmpty;
        onChanged?.call(textController.text);
      }

      textController.addListener(onTextChanged);
      return () => textController.removeListener(onTextChanged);
    }, [textController, onChanged]);

    void clearText() {
      textController.clear();
      onChanged?.call('');
    }

    return Container(
      height: Sizes.size48,
      decoration: BoxDecoration(
        color: context.colorScheme.surface,
        borderRadius: BorderRadius.circular(Sizes.size12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            offset: const Offset(Sizes.size0, Sizes.size4),
            blurRadius: Sizes.size32,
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
              key: const Key(WidgetKeys.searchField),
              controller: textController,
              onSubmitted: onSubmitted,
              style: context.textTheme.bodyMedium.copyWith(
                color: context.colorScheme.onSurface,
              ),
              decoration: InputDecoration(
                hintText: hintText,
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
          if (hasText.value)
            GestureDetector(
              onTap: clearText,
              child: Padding(
                padding: const EdgeInsets.only(right: Sizes.size16),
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
