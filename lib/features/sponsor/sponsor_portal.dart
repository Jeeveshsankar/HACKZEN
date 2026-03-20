import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../app/theme/colors.dart';
import '../../app/theme/nebula_background.dart';
import '../../app/theme/typography.dart';
import '../../core/widgets/hackzen_card.dart';
import '../../core/widgets/hackzen_badge.dart';
import '../../core/widgets/hackzen_button.dart';
import '../../core/widgets/hackzen_toast.dart';
import '../../core/widgets/hackzen_bottom_sheet.dart';
import '../../core/providers/hackathon_provider.dart';
import '../../core/models/user_model.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SponsorPortal extends ConsumerStatefulWidget {
  const SponsorPortal({super.key});

  @override
  ConsumerState<SponsorPortal> createState() => _SponsorPortalState();
}

class _SponsorPortalState extends ConsumerState<SponsorPortal> {
  final List<String> _contactedIds = [];

  void _showCandidateProfile(TalentNode user) {
    HackZenBottomSheet.show(
      context: context,
      title: "Talent Acquisition",
      child: Column(
        children: [
          Icon(Icons.psychology_rounded, size: 80, color: user.color),
          const SizedBox(height: 16),
          Text(user.name, style: HackZenTypography.heading2),
          Text(
            "Verified Skill Matrix: ${user.skills.join(', ')}",
            style: HackZenTypography.bodySmall.copyWith(color: user.color),
          ),
          const SizedBox(height: 32),
          Text(
            user.bio.isEmpty
                ? "Top-tier performance in technical execution. Highly recommended for Senior Engineering orbits."
                : user.bio,
            textAlign: TextAlign.center,
            style: HackZenTypography.bodySmall.copyWith(height: 1.6),
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              Expanded(
                child: HackZenButton(
                  label: "Message Node",
                  style: HackZenButtonStyle.secondary,
                  onTap: () => context.push('/chat/${user.name}'),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: HackZenButton(
                  label: "Initialize Hire",
                  accentColor: HackZenColors.sponsor,
                  onTap: () {
                    setState(() => _contactedIds.add(user.id));
                    Navigator.pop(context);
                    HackZenToast.show(
                      context,
                      message:
                          "Hiring transmission sent to global HR node for ${user.name}.",
                    );
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final talentsAsync = ref.watch(talentsStreamProvider);

    return Scaffold(
      body: NebulaBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "SPONSOR ENGINE",
                          style: HackZenTypography.label.copyWith(
                            letterSpacing: 4,
                            color: HackZenColors.sponsor,
                          ),
                        ),
                        Text(
                          "Talent Reservoir",
                          style: HackZenTypography.heading1,
                        ),
                      ],
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.logout_rounded,
                        color: Colors.white70,
                      ),
                      onPressed: () => context.go('/role-selection'),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                HackZenCard(
                  accentColor: HackZenColors.sponsor,
                  title: "Brand Pulse",
                  subtitle: "14,285 Total Impressions",
                  body: Column(
                    children: [
                      const SizedBox(height: 16),
                      LinearProgressIndicator(
                        value: 0.72,
                        color: HackZenColors.sponsor,
                        backgroundColor: HackZenColors.glassHigh,
                        minHeight: 10,
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Target Reach: 20k",
                            style: HackZenTypography.caption,
                          ),
                          Text(
                            "72%",
                            style: HackZenTypography.code.copyWith(
                              color: HackZenColors.sponsor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  "HIGH-VALUE TARGETS",
                  style: HackZenTypography.label.copyWith(
                    fontSize: 10,
                    color: HackZenColors.textMuted,
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: talentsAsync.when(
                    data:
                        (talents) => ListView.builder(
                          physics: const BouncingScrollPhysics(),
                          itemCount: talents.length,
                          itemBuilder: (context, index) {
                            final user = talents[index];
                            final isContacted = _contactedIds.contains(user.id);
                            return Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: HackZenCard(
                                    onTap: () => _showCandidateProfile(user),
                                    title: user.name,
                                    subtitle: user.skills.join(', '),
                                    accentColor:
                                        isContacted
                                            ? Colors.greenAccent
                                            : user.color,
                                    trailing: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        if (isContacted)
                                          const Icon(
                                            Icons.check_circle_rounded,
                                            color: Colors.greenAccent,
                                            size: 20,
                                          ),
                                        const SizedBox(width: 12),
                                        const HackZenBadge(
                                          label: "HIRE",
                                          color: Colors.white10,
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                                .animate()
                                .fadeIn(delay: (index * 80).ms)
                                .slideX(begin: 0.1, end: 0);
                          },
                        ),
                    loading:
                        () => const Center(child: CircularProgressIndicator()),
                    error: (e, r) => Text("Error: $e"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
