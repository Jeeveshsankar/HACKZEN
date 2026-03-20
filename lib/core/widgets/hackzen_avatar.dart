import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../app/theme/colors.dart';
import 'hackzen_skeleton.dart';

class HackZenAvatar extends StatelessWidget {
  final String? imageUrl;
  final double size;
  final Color? ringColor;
  final bool isOnline;

  const HackZenAvatar({
    super.key,
    this.imageUrl,
    this.size = 50,
    this.ringColor,
    this.isOnline = false,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveRingColor = ringColor ?? HackZenColors.violet;

    return Stack(
      children: [
        Container(
          width: size,
          height: size,
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: SweepGradient(
              colors: [
                effectiveRingColor,
                effectiveRingColor.withValues(alpha: 0.0),
                effectiveRingColor,
              ],
            ),
          ),
          child: Container(
            padding: const EdgeInsets.all(2),
            decoration: const BoxDecoration(
              color: HackZenColors.background,
              shape: BoxShape.circle,
            ),
            child: ClipOval(
              child:
                  imageUrl != null && imageUrl!.isNotEmpty
                      ? CachedNetworkImage(
                        imageUrl: imageUrl!,
                        fit: BoxFit.cover,
                        placeholder:
                            (context, url) =>
                                HackZenSkeleton(width: size, height: size),
                        errorWidget:
                            (context, url, error) => _buildPlaceholder(),
                      )
                      : _buildPlaceholder(),
            ),
          ),
        ),
        if (isOnline)
          Positioned(
            right: 2,
            bottom: 2,
            child: Container(
              width: size * 0.25,
              height: size * 0.25,
              decoration: BoxDecoration(
                color: HackZenColors.cyan,
                shape: BoxShape.circle,
                border: Border.all(color: HackZenColors.background, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: HackZenColors.cyan.withValues(alpha: 0.5),
                    blurRadius: 4,
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      color: HackZenColors.glassMid,
      child: Icon(
        Icons.person_rounded,
        color: HackZenColors.textMuted,
        size: size * 0.5,
      ),
    );
  }
}
