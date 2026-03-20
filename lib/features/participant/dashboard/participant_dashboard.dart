import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:go_router/go_router.dart';
import '../../../app/theme/colors.dart';
import '../../../app/theme/typography.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/hackzen_card.dart';
import '../../../core/widgets/hackzen_badge.dart';
import '../../../core/widgets/hackzen_avatar.dart';
import '../../../core/providers/hackathon_provider.dart';
import '../../../core/models/hackathon.dart';
import '../../../core/widgets/hackzen_button.dart';
import '../../../core/widgets/hackzen_bottom_sheet.dart';
import '../../../core/widgets/hackzen_toast.dart';
import '../../../core/providers/portal_provider.dart';

class ParticipantDashboard extends ConsumerWidget {
  const ParticipantDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeHackathon = ref.watch(activeHackathonProvider).valueOrNull;
    final recommendations =
        ref.watch(upcomingHackathonsProvider).valueOrNull ?? [];

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: AnimationLimiter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: AnimationConfiguration.toStaggeredList(
              duration: const Duration(milliseconds: 600),
              childAnimationBuilder:
                  (widget) => SlideAnimation(
                    verticalOffset: 30.0,
                    child: FadeInAnimation(child: widget),
                  ),
              children: [
                const SizedBox(height: 10),
                _buildHeader(context, ref),
                const SizedBox(height: 32),
                if (activeHackathon != null) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "CURRENT BATTLE",
                        style: HackZenTypography.label.copyWith(
                          letterSpacing: 2,
                          color: HackZenColors.violet,
                        ),
                      ),
                      Text(
                        "14:22:05 REMAINING",
                        style: HackZenTypography.code.copyWith(
                          fontSize: 10,
                          color: HackZenColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildActiveHackathon(context, ref, activeHackathon),
                  const SizedBox(height: 32),
                ],
                Text(
                  "YOUR PERFORMANCE",
                  style: HackZenTypography.label.copyWith(
                    letterSpacing: 2,
                    color: HackZenColors.cyan,
                  ),
                ),
                const SizedBox(height: 12),
                _buildQuickStats(),
                const SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "HOT CHALLENGES",
                      style: HackZenTypography.label.copyWith(
                        letterSpacing: 2,
                        color: HackZenColors.pink,
                      ),
                    ),
                    GestureDetector(
                      onTap:
                          () =>
                              ref
                                  .read(participantTabIndexProvider.notifier)
                                  .state = 1,
                      child: Text(
                        "VIEW ALL",
                        style: HackZenTypography.label.copyWith(
                          fontSize: 10,
                          color: HackZenColors.cyan,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildRecommendations(context, recommendations),
                const SizedBox(height: 32),
                _buildTeamPulse(context, ref),
                const SizedBox(height: 120),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, WidgetRef ref) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "System Online, Jeevesh",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: HackZenTypography.heading2.copyWith(fontSize: 24),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap:
                        () =>
                            ref
                                .read(participantTabIndexProvider.notifier)
                                .state = 2,
                    child: Text(
                      "3 Active Team Invites",
                      style: HackZenTypography.bodySmall.copyWith(
                        color: HackZenColors.cyan,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: () => ref.read(participantTabIndexProvider.notifier).state = 4,
          child: const HackZenAvatar(size: 58, isOnline: true),
        ),
      ],
    );
  }

  Widget _buildActiveHackathon(
    BuildContext context,
    WidgetRef ref,
    Hackathon hackathon,
  ) {
    return HackZenCard(
      accentColor: hackathon.accentColor,
      title: hackathon.title,
      subtitle: "Organized by ${hackathon.organizer}",
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const HackZenBadge(
                label: "PHASE 3: DEVELOPMENT",
                color: Colors.blue,
                isGlowing: true,
              ),
              const Spacer(),
              _buildParticipantAvatars(),
            ],
          ),
          const SizedBox(height: 24),
          Stack(
            children: [
              Container(
                height: 8,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: HackZenColors.glass,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              AnimatedFractionallySizedBox(
                duration: const Duration(milliseconds: 1000),
                widthFactor: hackathon.progress,
                child: Container(
                  height: 8,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [hackathon.accentColor, HackZenColors.cyan],
                    ),
                    borderRadius: BorderRadius.circular(4),
                    boxShadow: [
                      BoxShadow(
                        color: hackathon.accentColor.withValues(alpha: 0.4),
                        blurRadius: 15,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Milestone: MVP Completion",
                style: HackZenTypography.label.copyWith(
                  fontSize: 10,
                  color: HackZenColors.textMuted,
                ),
              ),
              Text(
                "${(hackathon.progress * 100).toInt()}% COMPLETE",
                style: HackZenTypography.code.copyWith(
                  fontSize: 11,
                  color: hackathon.accentColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: HackZenButton(
                  label: "Join Huddle",
                  style: HackZenButtonStyle.primary,
                  accentColor: hackathon.accentColor,
                  icon: Icons.videocam_rounded,
                  onTap: () => context.push('/video-huddle/${hackathon.title}'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: HackZenButton(
                  label: "Submit WIP",
                  style: HackZenButtonStyle.secondary,
                  onTap:
                      () =>
                          ref.read(participantTabIndexProvider.notifier).state =
                              3,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildParticipantAvatars() {
    return Row(
      children: [
        for (int i = 0; i < 3; i++)
          Align(
            widthFactor: 0.6,
            child: CircleAvatar(
              radius: 14,
              backgroundColor: HackZenColors.backgroundElevated,
              child: CircleAvatar(
                radius: 12,
                backgroundImage: NetworkImage('https://i.pravatar.cc/100?u=$i'),
              ),
            ),
          ),
        const SizedBox(width: 12),
        Text("+12", style: HackZenTypography.caption),
      ],
    );
  }

  Widget _buildQuickStats() {
    return Row(
      children: [
        Expanded(
          child: _StatPill(
            label: "Wins",
            value: "08",
            color: HackZenColors.violet,
            icon: Icons.emoji_events_rounded,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _StatPill(
            label: "Rep",
            value: "2.4k",
            color: HackZenColors.cyan,
            icon: Icons.bolt_rounded,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _StatPill(
            label: "Streak",
            value: "15d",
            color: HackZenColors.amber,
            icon: Icons.local_fire_department_rounded,
          ),
        ),
      ],
    );
  }

  Widget _buildRecommendations(BuildContext context, List<Hackathon> list) {
    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: list.length,
        itemBuilder: (context, index) {
          final h = list[index];
          return Container(
            width: 280,
            margin: const EdgeInsets.only(right: 20),
            child: GlassCard(
              padding: const EdgeInsets.all(20),
              shadowColor: h.accentColor,
              onTap: () => _showHackathonDetails(context, h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      HackZenBadge(
                        label: "AI MATCH 98%",
                        color: h.accentColor.withValues(alpha: 0.8),
                      ),
                      Icon(
                        Icons.more_vert_rounded,
                        size: 20,
                        color: HackZenColors.textMuted,
                      ),
                    ],
                  ),
                  const Spacer(),
                  Text(
                    h.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: HackZenTypography.heading2.copyWith(fontSize: 18),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(
                        Icons.payments_rounded,
                        size: 14,
                        color: HackZenColors.amber,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        h.prizePool,
                        style: HackZenTypography.bodySmall.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      Text("Ends in 4d", style: HackZenTypography.caption),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _showHackathonDetails(BuildContext context, Hackathon h) {
    HackZenBottomSheet.show(
      context: context,
      title: "Challenge Details",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: h.accentColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.rocket_launch_rounded, color: h.accentColor),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      h.title,
                      style: HackZenTypography.heading2.copyWith(fontSize: 18),
                    ),
                    Text(h.organizer, style: HackZenTypography.bodySmall),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            "ABOUT THIS CHALLENGE",
            style: HackZenTypography.label.copyWith(
              fontSize: 10,
              color: HackZenColors.textMuted,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            h.description,
            style: HackZenTypography.bodySmall.copyWith(height: 1.6),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              for (final tag in h.tags)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: HackZenBadge(
                    label: tag,
                    color: HackZenColors.glassHigh,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 32),
          HackZenButton(
            label: "Register for Challenge",
            width: double.infinity,
            accentColor: h.accentColor,
            onTap: () {
              Navigator.pop(context);
              HackZenToast.show(
                context,
                message:
                    "Successfully registered! Team formation starts in 12h.",
                icon: Icons.check_circle_rounded,
              );
            },
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildTeamPulse(BuildContext context, WidgetRef ref) {
    final talentsAsync = ref.watch(talentsStreamProvider);

    return GlassCard(
      padding: const EdgeInsets.all(24),
      shadowColor: HackZenColors.cyan,
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.hub_rounded, color: HackZenColors.cyan),
              const SizedBox(width: 12),
              Text(
                "TEAM PULSE",
                style: HackZenTypography.label.copyWith(
                  color: HackZenColors.cyan,
                  letterSpacing: 2,
                ),
              ),
              const Spacer(),
              const HackZenBadge(
                label: "ALPHA TEAM",
                color: HackZenColors.glassHigh,
              ),
            ],
          ),
          const SizedBox(height: 24),
          talentsAsync.when(
            data: (talents) {
              return Column(
                children:
                    talents
                        .map(
                          (t) => _PulseRow(
                            name: t.name,
                            status:
                                t.isOnline ? "Active: ${t.role}" : "Offline",
                            isOnline: t.isOnline,
                          ),
                        )
                        .toList(),
              );
            },
            loading: () => const LinearProgressIndicator(),
            error: (_, __) => const Text("Pulse interrupted"),
          ),
          const SizedBox(height: 20),
          HackZenButton(
            label: "Open Alpha Channel",
            style: HackZenButtonStyle.secondary,
            width: double.infinity,
            height: 48,
            onTap: () => context.push('/chat/Alpha-Team'),
          ),
        ],
      ),
    );
  }
}

class _PulseRow extends StatelessWidget {
  final String name;
  final String status;
  final bool isOnline;

  const _PulseRow({
    required this.name,
    required this.status,
    required this.isOnline,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color:
                  isOnline
                      ? Colors.green.withValues(alpha: 0.1)
                      : Colors.grey.withValues(alpha: 0.1),
            ),
            child: Icon(
              Icons.person_outline_rounded,
              size: 16,
              color: isOnline ? Colors.green : Colors.grey,
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: HackZenTypography.bodySmall.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                status,
                style: HackZenTypography.caption.copyWith(fontSize: 10),
              ),
            ],
          ),
          const Spacer(),
          if (isOnline)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.green.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                "ACTIVE",
                style: TextStyle(
                  color: Colors.green,
                  fontSize: 8,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;

  const _StatPill({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 8),
      shadowColor: color,
      child: Column(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 12),
          Text(
            value,
            style: HackZenTypography.heading2.copyWith(
              fontSize: 24,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label.toUpperCase(),
            style: HackZenTypography.label.copyWith(
              fontSize: 9,
              letterSpacing: 1,
              color: HackZenColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
