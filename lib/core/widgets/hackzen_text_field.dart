import 'package:flutter/material.dart';
import '../../app/theme/colors.dart';
import '../../app/theme/typography.dart';
import '../../app/theme/animations.dart';

class HackZenTextField extends StatefulWidget {
  final String label;
  final String? hint;
  final IconData? icon;
  final bool isPassword;
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final Color? accentColor;
  final VoidCallback? onEditingComplete;
  final ValueChanged<String>? onChanged;
  final int maxLines;

  const HackZenTextField({
    super.key,
    required this.label,
    this.hint,
    this.icon,
    this.isPassword = false,
    this.controller,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.accentColor,
    this.onEditingComplete,
    this.onChanged,
    this.maxLines = 1,
  });

  @override
  State<HackZenTextField> createState() => _HackZenTextFieldState();
}

class _HackZenTextFieldState extends State<HackZenTextField> {
  bool _isFocused = false;
  bool _obscureText = true;
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(() {
      setState(() => _isFocused = _focusNode.hasFocus);
    });
    _obscureText = widget.isPassword;
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final effectiveAccentColor = widget.accentColor ?? HackZenColors.violet;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(left: 8, bottom: 8),
            child: Text(
              widget.label.toUpperCase(),
              style: HackZenTypography.label.copyWith(
                color:
                    _isFocused ? effectiveAccentColor : HackZenColors.textMuted,
                letterSpacing: 2,
                fontSize: 10,
              ),
            ),
          ),
        AnimatedContainer(
          duration: HackZenAnimations.element,
          decoration: BoxDecoration(
            color:
                _isFocused
                    ? HackZenColors.glassMid.withValues(alpha: 0.15)
                    : HackZenColors.glassMid.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color:
                  _isFocused
                      ? effectiveAccentColor.withValues(alpha: 0.5)
                      : HackZenColors.glassBorder.withValues(alpha: 0.2),
              width: 1.5,
            ),
            boxShadow: [
              if (_isFocused)
                BoxShadow(
                  color: effectiveAccentColor.withValues(alpha: 0.1),
                  blurRadius: 20,
                  spreadRadius: -5,
                ),
            ],
          ),
          child: TextFormField(
            controller: widget.controller,
            focusNode: _focusNode,
            obscureText: _obscureText,
            keyboardType: widget.keyboardType,
            validator: widget.validator,
            onEditingComplete: widget.onEditingComplete,
            onChanged: widget.onChanged,
            maxLines: widget.maxLines,
            style: HackZenTypography.bodyMedium.copyWith(
              color: Colors.white,
              fontSize: 15,
            ),
            cursorColor: effectiveAccentColor,
            decoration: InputDecoration(
              hintText: widget.hint,
              hintStyle: HackZenTypography.bodySmall.copyWith(
                color: HackZenColors.textMuted,
                fontSize: 13,
              ),
              prefixIcon:
                  widget.icon != null
                      ? Icon(
                        widget.icon,
                        color:
                            _isFocused
                                ? effectiveAccentColor
                                : HackZenColors.textMuted,
                        size: 20,
                      )
                      : null,
              suffixIcon:
                  widget.isPassword
                      ? IconButton(
                        icon: Icon(
                          _obscureText
                              ? Icons.visibility_off_rounded
                              : Icons.visibility_rounded,
                          color: HackZenColors.textMuted,
                          size: 20,
                        ),
                        onPressed:
                            () => setState(() => _obscureText = !_obscureText),
                      )
                      : (widget.controller?.text.isNotEmpty == true &&
                              _isFocused
                          ? IconButton(
                            icon: const Icon(
                              Icons.close_rounded,
                              color: HackZenColors.textMuted,
                              size: 20,
                            ),
                            onPressed: () => widget.controller?.clear(),
                          )
                          : null),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 18,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
