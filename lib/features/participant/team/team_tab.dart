import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../../../app/theme/typography.dart';
import '../../../core/widgets/hackzen_card.dart';
import '../../../core/widgets/hackzen_avatar.dart';
import '../../../app/theme/colors.dart';
import '../../../core/widgets/hackzen_badge.dart';
import '../../../core/widgets/hackzen_button.dart';
import '../../../core/widgets/hackzen_toast.dart';
import '../../../core/widgets/hackzen_bottom_sheet.dart';
import '../../../core/providers/hackathon_provider.dart';
import '../../../core/models/user_model.dart';
import '../../../core/services/backend_service.dart';

class TeamTab extends ConsumerWidget {
  const TeamTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final talentsAsync = ref.watch(talentsStreamProvider);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "TALENT MATRIX",
                      style: HackZenTypography.label.copyWith(
                        letterSpacing: 4,
                        color: HackZenColors.violet,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Forge Your Team.",
                      style: HackZenTypography.heading1.copyWith(fontSize: 32),
                    ),
                  ],
                ),
                _buildActiveIndicator(),
              ],
            ),
            const SizedBox(height: 32),
            Expanded(
              child: talentsAsync.when(
                data:
                    (talents) => AnimationLimiter(
                      child: GridView.builder(
                        physics: const BouncingScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                              childAspectRatio: 0.62,
                            ),
                        itemCount: talents.length,
                        itemBuilder: (context, index) {
                          final user = talents[index];
                          return AnimationConfiguration.staggeredGrid(
                            position: index,
                            duration: const Duration(milliseconds: 600),
                            columnCount: 2,
                            child: ScaleAnimation(
                              child: FadeInAnimation(
                                child: HackZenCard(
                                  onTap: () => _showUserSession(context, user),
                                  accentColor: user.color,
                                  title: user.name,
                                  subtitle: user.role,
                                  body: Column(
                                    children: [
                                      const SizedBox(height: 8),
                                      Hero(
                                        tag: 'avatar_${user.id}',
                                        child: HackZenAvatar(
                                          size: 70,
                                          isOnline: user.isOnline,
                                          ringColor: user.color,
                                        ),
                                      ),
                                      const SizedBox(height: 16),
                                      Wrap(
                                        spacing: 4,
                                        runSpacing: 4,
                                        alignment: WrapAlignment.center,
                                        children:
                                            user.skills
                                                .take(2)
                                                .map(
                                                  (skill) => HackZenBadge(
                                                    label: skill,
                                                    color: user.color
                                                        .withValues(
                                                          alpha: 0.15,
                                                        ),
                                                  ),
                                                )
                                                .toList(),
                                      ),
                                      const Spacer(),
                                      user.isInvited
                                          ? _buildInvitedTag(user.color)
                                          : HackZenButton(
                                            label: "Invite",
                                            height: 40,
                                            width: double.infinity,
                                            accentColor: user.color,
                                            onTap: () {
                                              backendService.inviteTalent(
                                                user.id,
                                              );
                                              HackZenToast.show(
                                                context,
                                                message:
                                                    "Invitation transmitted to ${user.name}",
                                                icon: Icons.send_rounded,
                                              );
                                            },
                                          ),
                                    ],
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
                        color: HackZenColors.violet,
                      ),
                    ),
                error:
                    (e, r) => Center(
                      child: Text(
                        "Connection lost: $e",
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

  Widget _buildActiveIndicator() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: HackZenColors.violet.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: HackZenColors.violet.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.hub_rounded, color: HackZenColors.violet, size: 12),
          const SizedBox(width: 6),
          Text(
            "LIVE NODES",
            style: HackZenTypography.label.copyWith(
              fontSize: 8,
              color: HackZenColors.violet,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInvitedTag(Color color) {
    return Container(
      height: 40,
      width: double.infinity,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Center(
        child: Text(
          "SENT",
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: 12,
            letterSpacing: 2,
          ),
        ),
      ),
    );
  }

  void _showUserSession(BuildContext context, TalentNode user) {
    HackZenBottomSheet.show(
      context: context,
      title: "Talent Profile",
      child: Column(
        children: [
          HackZenAvatar(
            size: 100,
            isOnline: user.isOnline,
            ringColor: user.color,
          ),
          const SizedBox(height: 24),
          Text(
            user.name,
            style: HackZenTypography.heading1.copyWith(fontSize: 28),
          ),
          Text(
            user.role,
            style: HackZenTypography.bodyMedium.copyWith(color: user.color),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _UserStat(label: "Wins", value: user.wins.toString()),
              const SizedBox(width: 32),
              _UserStat(label: "Rep", value: user.rep),
            ],
          ),
          const SizedBox(height: 32),
          Text(
            user.bio.isEmpty
                ? "Specialized in high-performance system architecture. Looking for an AI project."
                : user.bio,
            textAlign: TextAlign.center,
            style: HackZenTypography.bodySmall.copyWith(
              height: 1.6,
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
          const SizedBox(height: 32),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children:
                user.skills
                    .map(
                      (skill) => HackZenBadge(
                        label: skill,
                        color: user.color.withValues(alpha: 0.1),
                      ),
                    )
                    .toList(),
          ),
          const SizedBox(height: 40),
          Row(
            children: [
              Expanded(
                child: HackZenButton(
                  label: "Message",
                  style: HackZenButtonStyle.secondary,
                  onTap:
                      () => HackZenToast.show(
                        context,
                        message: "Channel encryption in progress...",
                      ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child:
                    user.isInvited
                        ? Container(
                          height: 54,
                          decoration: BoxDecoration(
                            color: user.color.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Center(
                            child: Text(
                              "PENDING",
                              style: TextStyle(
                                color: user.color,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        )
                        : HackZenButton(
                          label: "Invite to Team",
                          accentColor: user.color,
                          onTap: () {
                            backendService.inviteTalent(user.id);
                            Navigator.pop(context);
                            HackZenToast.show(
                              context,
                              message: "Invitation transmitted to ${user.name}",
                              icon: Icons.send_rounded,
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
}

class _UserStat extends StatelessWidget {
  final String label;
  final String value;
  const _UserStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: HackZenTypography.heading2.copyWith(
            fontSize: 18,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: HackZenTypography.label.copyWith(
            fontSize: 9,
            color: HackZenColors.textMuted,
          ),
        ),
      ],
    );
  }
}
