import 'package:flutter/material.dart';
import '../../app/theme/colors.dart';
import '../../app/theme/typography.dart';

class HackZenBadge extends StatelessWidget {
  final String label;
  final Color? color;
  final bool isGlowing;

  const HackZenBadge({
    super.key,
    required this.label,
    this.color,
    this.isGlowing = false,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? HackZenColors.violet;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: effectiveColor.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(50),
        border: Border.all(
          color: effectiveColor.withValues(alpha: 0.25),
          width: 1.0,
        ),
        boxShadow: [
          if (isGlowing)
            BoxShadow(
              color: effectiveColor.withValues(alpha: 0.3),
              blurRadius: 10,
              spreadRadius: 1,
            ),
        ],
      ),
      child: Text(
        label.toUpperCase(),
        style: HackZenTypography.label.copyWith(
          color: effectiveColor,
          fontSize: 9,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.0,
        ),
      ),
    );
  }
}
