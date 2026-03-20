import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../../../core/widgets/hackzen_search_bar.dart';
import '../../../app/theme/typography.dart';
import '../../../core/widgets/hackzen_card.dart';
import '../../../app/theme/colors.dart';
import '../../../core/widgets/hackzen_badge.dart';
import '../../../core/providers/hackathon_provider.dart';
import '../../../core/widgets/hackzen_bottom_sheet.dart';
import '../../../core/widgets/hackzen_button.dart';
import '../../../core/widgets/hackzen_toast.dart';
import '../../../core/models/hackathon.dart';
import '../../../core/services/backend_service.dart';

class DiscoveryTab extends ConsumerWidget {
  const DiscoveryTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hackathonsAsync = ref.watch(upcomingHackathonsProvider);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Text(
              "ARENAS",
              style: HackZenTypography.label.copyWith(
                letterSpacing: 4,
                color: HackZenColors.cyan,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Find your battle.",
              style: HackZenTypography.heading1.copyWith(fontSize: 32),
            ),
            const SizedBox(height: 24),
            const HackZenSearchBar(),
            const SizedBox(height: 24),
            Expanded(
              child: hackathonsAsync.when(
                data:
                    (list) => AnimationLimiter(
                      child: ListView.builder(
                        physics: const BouncingScrollPhysics(),
                        itemCount: list.length,
                        itemBuilder: (context, index) {
                          final h = list[index];
                          return AnimationConfiguration.staggeredList(
                            position: index,
                            duration: const Duration(milliseconds: 600),
                            child: SlideAnimation(
                              verticalOffset: 50.0,
                              child: FadeInAnimation(
                                child: Padding(
                                  padding: const EdgeInsets.only(bottom: 20),
                                  child: HackZenCard(
                                    onTap:
                                        () => _showHackathonDetails(context, h),
                                    accentColor: h.accentColor,
                                    title: h.title,
                                    subtitle: h.organizer,
                                    body: Column(
                                      children: [
                                        const SizedBox(height: 12),
                                        Text(
                                          h.description,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: HackZenTypography.bodySmall
                                              .copyWith(
                                                color:
                                                    HackZenColors.textSecondary,
                                              ),
                                        ),
                                        const SizedBox(height: 16),
                                        Row(
                                          children: [
                                            Wrap(
                                              spacing: 6,
                                              children:
                                                  h.tags
                                                      .take(2)
                                                      .map(
                                                        (tag) => HackZenBadge(
                                                          label: tag,
                                                          color: h.accentColor
                                                              .withValues(
                                                                alpha: 0.1,
                                                              ),
                                                        ),
                                                      )
                                                      .toList(),
                                            ),
                                            const Spacer(),
                                            Text(
                                              h.prizePool,
                                              style: HackZenTypography.heading2
                                                  .copyWith(
                                                    fontSize: 14,
                                                    color: h.accentColor,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                loading:
                    () => const Center(
                      child: CircularProgressIndicator(
                        color: HackZenColors.cyan,
                      ),
                    ),
                error:
                    (e, r) => Center(
                      child: Text(
                        "Radar Jammed: $e",
                        style: HackZenTypography.bodySmall,
                      ),
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showHackathonDetails(BuildContext context, Hackathon h) {
    HackZenBottomSheet.show(
      context: context,
      title: "Arena Intelligence",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: h.accentColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.rocket_launch_rounded, color: h.accentColor),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(h.title, style: HackZenTypography.heading2),
                    Text(
                      h.organizer,
                      style: HackZenTypography.bodySmall.copyWith(
                        color: h.accentColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          Text(
            "MISSION PARAMETERS",
            style: HackZenTypography.label.copyWith(letterSpacing: 2),
          ),
          const SizedBox(height: 12),
          Text(
            h.description,
            style: HackZenTypography.bodySmall.copyWith(
              height: 1.6,
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              _InfoChip(
                label: "Prize",
                value: h.prizePool,
                icon: Icons.emoji_events_rounded,
              ),
              const SizedBox(width: 24),
              _InfoChip(
                label: "Nodes",
                value: "2.4k Enrolled",
                icon: Icons.hub_rounded,
              ),
            ],
          ),
          const SizedBox(height: 48),
          HackZenButton(
            label: h.isApplied ? "UPLINK SECURED" : "INITIALIZE DEPLOYMENT",
            width: double.infinity,
            height: 60,
            accentColor: h.accentColor,
            onTap:
                h.isApplied
                    ? null
                    : () {
                      backendService.applyToHackathon(h.id);
                      Navigator.pop(context);
                      HackZenToast.show(
                        context,
                        message: "Application sequence initiated.",
                        icon: Icons.check_circle_rounded,
                      );
                    },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _InfoChip({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 14, color: HackZenColors.textMuted),
            const SizedBox(width: 6),
            Text(
              label,
              style: HackZenTypography.label.copyWith(
                fontSize: 10,
                color: HackZenColors.textMuted,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: HackZenTypography.bodySmall.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}
