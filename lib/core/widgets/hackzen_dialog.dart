import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../app/theme/typography.dart';
import 'glass_card.dart';

class HackZenDialog extends StatelessWidget {
  final String title;
  final String message;
  final List<Widget>? actions;
  final Widget? icon;

  const HackZenDialog({
    super.key,
    required this.title,
    required this.message,
    this.actions,
    this.icon,
  });

  static Future<T?> show<T>({
    required BuildContext context,
    required String title,
    required String message,
    List<Widget>? actions,
    Widget? icon,
  }) {
    return showDialog<T>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.6),
      builder:
          (context) => HackZenDialog(
            title: title,
            message: message,
            actions: actions,
            icon: icon,
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child:
            GlassCard(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (icon != null) ...[icon!, const SizedBox(height: 24)],
                      Text(
                        title,
                        style: HackZenTypography.heading2,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        message,
                        style: HackZenTypography.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                      if (actions != null) ...[
                        const SizedBox(height: 32),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: actions!,
                        ),
                      ],
                    ],
                  ),
                )
                .animate()
                .scale(
                  begin: const Offset(0.9, 0.9),
                  duration: 300.ms,
                  curve: Curves.easeOutBack,
                )
                .fadeIn(),
      ),
    );
  }
}
