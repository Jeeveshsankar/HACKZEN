import 'dart:ui';
import 'package:flutter/material.dart';
import '../../app/theme/colors.dart';

class HackZenBottomSheet extends StatelessWidget {
  final Widget child;
  final String? title;

  const HackZenBottomSheet({super.key, required this.child, this.title});

  static Future<T?> show<T>({
    required BuildContext context,
    required Widget child,
    String? title,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => HackZenBottomSheet(title: title, child: child),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
      child: Container(
        margin: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: HackZenColors.backgroundCard.withValues(alpha: 0.8),
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: HackZenColors.glassBorder),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: HackZenColors.glassHigh,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            if (title != null) ...[
              const SizedBox(height: 20),
              Text(
                title!.toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  letterSpacing: 2,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
            const SizedBox(height: 12),
            Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
                left: 20,
                right: 20,
                top: 10,
              ),
              child: child,
            ),
          ],
        ),
      ),
    );
  }
}
