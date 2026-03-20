import 'package:flutter/material.dart';
import '../../app/theme/colors.dart';
import '../../app/theme/typography.dart';
import '../../app/theme/animations.dart';

class HackZenTabBar extends StatelessWidget {
  final List<String> tabs;
  final int selectedIndex;
  final Function(int) onTabChanged;
  final Color? accentColor;

  const HackZenTabBar({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onTabChanged,
    this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveAccentColor = accentColor ?? HackZenColors.violet;

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: HackZenColors.glassMid,
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: HackZenColors.glassBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(tabs.length, (index) {
          final isSelected = selectedIndex == index;
          return GestureDetector(
            onTap: () {
              if (!isSelected) {
                onTabChanged(index);
              }
            },
            child: AnimatedContainer(
              duration: HackZenAnimations.element,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? effectiveAccentColor : Colors.transparent,
                borderRadius: BorderRadius.circular(50),
                boxShadow:
                    isSelected
                        ? [
                          BoxShadow(
                            color: effectiveAccentColor.withValues(alpha: 0.3),
                            blurRadius: 10,
                          ),
                        ]
                        : [],
              ),
              child: Text(
                tabs[index].toUpperCase(),
                style: HackZenTypography.label.copyWith(
                  color: isSelected ? Colors.black : HackZenColors.textMuted,
                  fontSize: 12,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
