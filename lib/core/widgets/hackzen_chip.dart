import 'package:flutter/material.dart';
import '../../app/theme/colors.dart';
import '../../app/theme/typography.dart';
import '../../app/theme/animations.dart';

class HackZenChip extends StatelessWidget {
  final String label;
  final VoidCallback? onDeleted;
  final Color? color;

  const HackZenChip({
    super.key,
    required this.label,
    this.onDeleted,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? HackZenColors.violet;

    return AnimatedContainer(
      duration: HackZenAnimations.element,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: HackZenColors.glassMid,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: effectiveColor.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: HackZenTypography.bodySmall.copyWith(
              color: HackZenColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (onDeleted != null) ...[
            const SizedBox(width: 8),
            GestureDetector(
              onTap: onDeleted,
              child: Icon(Icons.close_rounded, size: 14, color: effectiveColor),
            ),
          ],
        ],
      ),
    );
  }
}
