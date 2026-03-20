import 'package:flutter/material.dart';
import '../../app/theme/colors.dart';
import '../../app/theme/typography.dart';
import '../../app/theme/animations.dart';

class HackZenProgress extends StatelessWidget {
  final double value;
  final String? label;
  final Color? color;

  const HackZenProgress({
    super.key,
    required this.value,
    this.label,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? HackZenColors.violet;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label!.toUpperCase(),
                style: HackZenTypography.label.copyWith(
                  color: HackZenColors.textMuted,
                ),
              ),
              Text(
                '${(value * 100).toInt()}%',
                style: HackZenTypography.label.copyWith(color: effectiveColor),
              ),
            ],
          ),
          const SizedBox(height: 8),
        ],
        Container(
          height: 8,
          width: double.infinity,
          decoration: BoxDecoration(
            color: HackZenColors.glassMid,
            borderRadius: BorderRadius.circular(4),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return AnimatedContainer(
                duration: HackZenAnimations.element,
                width: constraints.maxWidth * value,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      effectiveColor,
                      effectiveColor.withBlue(255).withGreen(200),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(4),
                  boxShadow: [
                    BoxShadow(
                      color: effectiveColor.withValues(alpha: 0.3),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
