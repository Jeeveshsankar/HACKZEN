import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../app/theme/colors.dart';
import '../../app/theme/typography.dart';
import '../../app/theme/animations.dart';
import 'glass_card.dart';

enum HackZenButtonStyle { primary, secondary, ghost }

class HackZenButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final HackZenButtonStyle style;
  final IconData? icon;
  final bool isLoading;
  final double? width;
  final double? height;
  final Color? accentColor;

  const HackZenButton({
    super.key,
    required this.label,
    this.onTap,
    this.style = HackZenButtonStyle.primary,
    this.icon,
    this.isLoading = false,
    this.width,
    this.height,
    this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveAccentColor = accentColor ?? HackZenColors.violet;

    if (style == HackZenButtonStyle.secondary) {
      return GlassCard(
        width: width,
        height: height ?? 56,
        padding: EdgeInsets.zero,
        borderRadius: 50,
        tint: 0.15,
        borderOpacity: 0.3,
        shadowColor: effectiveAccentColor,
        onTap: onTap,
        child: Center(child: _buildContent(HackZenColors.textPrimary)),
      );
    }

    return AnimatedContainer(
      duration: HackZenAnimations.element,
      width: width,
      height: height,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap:
              onTap != null && !isLoading
                  ? () {
                    HapticFeedback.mediumImpact();
                    onTap!();
                  }
                  : null,
          borderRadius: BorderRadius.circular(50),
          child: _buildBody(),
        ),
      ),
    );
  }

  Widget _buildBody() {
    final effectiveAccentColor = accentColor ?? HackZenColors.violet;

    switch (style) {
      case HackZenButtonStyle.primary:
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                effectiveAccentColor,
                effectiveAccentColor.withBlue(255).withValues(green: 200),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(50),
            boxShadow: [
              BoxShadow(
                color: effectiveAccentColor.withValues(alpha: 0.4),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
              BoxShadow(
                color: Colors.white.withValues(alpha: 0.1),
                blurRadius: 0,
                offset: const Offset(0, -2),
                spreadRadius: -1,
              ),
            ],
          ),
          child: _buildContent(Colors.black),
        );
      case HackZenButtonStyle.secondary:
        return const SizedBox.shrink();
      case HackZenButtonStyle.ghost:
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: _buildContent(effectiveAccentColor),
        );
    }
  }

  Widget _buildContent(Color textColor) {
    if (isLoading) {
      return Center(
        child: SizedBox(
          height: 20,
          width: 20,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(textColor),
          ),
        ),
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 20, color: textColor),
          const SizedBox(width: 10),
        ],
        Text(
          label.toUpperCase(),
          style: HackZenTypography.label.copyWith(
            color: textColor,
            letterSpacing: 2.2,
            fontSize: 13,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }
}
