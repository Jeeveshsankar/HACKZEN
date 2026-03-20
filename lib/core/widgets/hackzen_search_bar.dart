import 'package:flutter/material.dart';
import '../../app/theme/colors.dart';
import '../../app/theme/animations.dart';
import '../../app/theme/typography.dart';

class HackZenSearchBar extends StatefulWidget {
  final Function(String)? onChanged;
  final Function(String)? onSubmitted;
  final String hint;

  const HackZenSearchBar({
    super.key,
    this.onChanged,
    this.onSubmitted,
    this.hint = "Search hackathons, teams, ideas...",
  });

  @override
  State<HackZenSearchBar> createState() => _HackZenSearchBarState();
}

class _HackZenSearchBarState extends State<HackZenSearchBar> {
  bool _isFocused = false;
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() => _isFocused = _focusNode.hasFocus);
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: HackZenAnimations.element,
      decoration: BoxDecoration(
        color: HackZenColors.glassMid,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color:
              _isFocused
                  ? HackZenColors.violet.withOpacity(0.5)
                  : HackZenColors.glassBorder,
        ),
        boxShadow:
            _isFocused
                ? [
                  BoxShadow(
                    color: HackZenColors.violet.withOpacity(0.1),
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
                ]
                : [],
      ),
      child: TextField(
        focusNode: _focusNode,
        onChanged: widget.onChanged,
        onSubmitted: widget.onSubmitted,
        style: HackZenTypography.bodyMedium.copyWith(color: Colors.white),
        decoration: InputDecoration(
          hintText: widget.hint,
          hintStyle: HackZenTypography.bodySmall.copyWith(
            color: HackZenColors.textMuted,
          ),
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: HackZenColors.textMuted,
          ),
          suffixIcon: IconButton(
            icon: const Icon(Icons.mic_rounded, color: HackZenColors.textMuted),
            onPressed: () {},
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }
}
