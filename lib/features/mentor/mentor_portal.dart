import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../app/theme/colors.dart';
import '../../app/theme/nebula_background.dart';
import '../../app/theme/typography.dart';
import '../../core/widgets/hackzen_card.dart';
import '../../core/widgets/hackzen_button.dart';
import '../../core/providers/hackathon_provider.dart';

class MentorPortal extends ConsumerStatefulWidget {
  const MentorPortal({super.key});

  @override
  ConsumerState<MentorPortal> createState() => _MentorPortalState();
}

class _MentorPortalState extends ConsumerState<MentorPortal> {
  final List<String> _readTeams = [];

  @override
  Widget build(BuildContext context) {
    final projectsAsync = ref.watch(projectsStreamProvider);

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
                          "MENTOR HUB",
                          style: HackZenTypography.label.copyWith(
                            letterSpacing: 4,
                            color: HackZenColors.mentor,
                          ),
                        ),
                        Text(
                          "Expert Session",
                          style: HackZenTypography.heading1,
                        ),
                      ],
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.exit_to_app_rounded,
                        color: Colors.white70,
                      ),
                      onPressed: () => context.go('/role-selection'),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                Text(
                  "VIRTUAL OFFICE HOURS",
                  style: HackZenTypography.label.copyWith(
                    fontSize: 10,
                    color: HackZenColors.textMuted,
                  ),
                ),
                const SizedBox(height: 16),
                HackZenCard(
                  onTap:
                      () => context.push('/video-huddle/Mentor-Office-Hours'),
                  accentColor: HackZenColors.mentor,
                  title: "16:00 - Architecture Review",
                  subtitle: "Live Sync Active",
                  body: Column(
                    children: [
                      const SizedBox(height: 16),
                      HackZenButton(
                        label: "INITIALIZE BROADCAST",
                        icon: Icons.videocam_rounded,
                        width: double.infinity,
                        accentColor: HackZenColors.mentor,
                        onTap:
                            () => context.push(
                              '/video-huddle/Mentor-Office-Hours',
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  "TEAM CONSULTATIONS",
                  style: HackZenTypography.label.copyWith(
                    fontSize: 10,
                    color: HackZenColors.textMuted,
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: projectsAsync.when(
                    data:
                        (projects) => ListView.builder(
                          physics: const BouncingScrollPhysics(),
                          itemCount: projects.length,
                          itemBuilder: (context, index) {
                            final teamName = projects[index].teamName;
                            final isRead = _readTeams.contains(teamName);
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: HackZenCard(
                                onTap: () {
                                  setState(() => _readTeams.add(teamName));
                                  context.push('/chat/$teamName');
                                },
                                accentColor:
                                    isRead
                                        ? HackZenColors.glassMid
                                        : HackZenColors.mentor,
                                title: teamName,
                                subtitle:
                                    "Topic: ${projects[index].title} Technical Strategy",
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    if (!isRead)
                                      Container(
                                        width: 8,
                                        height: 8,
                                        decoration: const BoxDecoration(
                                          color: HackZenColors.mentor,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                    const SizedBox(width: 12),
                                    const Icon(
                                      Icons.chevron_right_rounded,
                                      color: HackZenColors.textMuted,
                                    ),
                                  ],
                                ),
                              ),
                            );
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
