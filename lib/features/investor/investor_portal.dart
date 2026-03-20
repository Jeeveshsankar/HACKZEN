import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../app/theme/colors.dart';
import '../../app/theme/nebula_background.dart';
import '../../app/theme/typography.dart';
import '../../core/widgets/hackzen_card.dart';
import '../../core/widgets/hackzen_badge.dart';
import '../../core/widgets/hackzen_button.dart';
import '../../core/widgets/hackzen_toast.dart';
import '../../core/widgets/hackzen_bottom_sheet.dart';
import '../../core/providers/hackathon_provider.dart';
import '../../core/models/project.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

class InvestorPortal extends ConsumerStatefulWidget {
  const InvestorPortal({super.key});

  @override
  ConsumerState<InvestorPortal> createState() => _InvestorPortalState();
}

class _InvestorPortalState extends ConsumerState<InvestorPortal> {
  final List<String> _bookmarkedIds = [];

  void _showDealProtocol(Project project) {
    HackZenBottomSheet.show(
      context: context,
      title: "Venture Analysis",
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: project.accentColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  Icons.token_rounded,
                  color: project.accentColor,
                  size: 30,
                ),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(project.title, style: HackZenTypography.heading2),
                  Text(
                    "Velocity: High",
                    style: HackZenTypography.label.copyWith(
                      color: project.accentColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 32),
          Text(
            "Project scope: ${project.description}\n\nCurrent valuation estimated at \$2.4M based on node contributions and technical velocity. Built using ${project.techStack.join(', ')}.",
            style: HackZenTypography.bodySmall.copyWith(height: 1.6),
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              Expanded(
                child: HackZenButton(
                  label: "Request Deck",
                  style: HackZenButtonStyle.secondary,
                  onTap:
                      () => HackZenToast.show(
                        context,
                        message: "Encrypted pitch deck requested.",
                      ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: HackZenButton(
                  label: "Connect Builder",
                  icon: Icons.chat_bubble_outline_rounded,
                  onTap: () => context.push('/chat/${project.teamName}'),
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
                          "VENTURE NETWORK",
                          style: HackZenTypography.label.copyWith(
                            letterSpacing: 4,
                            color: HackZenColors.investor,
                          ),
                        ),
                        Text(
                          "Deal Flow Matrix",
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
                Expanded(
                  child: projectsAsync.when(
                    data:
                        (projects) => ListView.builder(
                          physics: const BouncingScrollPhysics(),
                          itemCount: projects.length,
                          itemBuilder: (context, index) {
                            final project = projects[index];
                            final isBookmarked = _bookmarkedIds.contains(
                              project.id,
                            );
                            return Padding(
                                  padding: const EdgeInsets.only(bottom: 16),
                                  child: HackZenCard(
                                    onTap: () => _showDealProtocol(project),
                                    title: project.title,
                                    subtitle: project.description,
                                    accentColor: project.accentColor,
                                    body: Row(
                                      children: [
                                        const HackZenBadge(
                                          label: "SEED",
                                          color: Colors.white12,
                                        ),
                                        const SizedBox(width: 8),
                                        const HackZenBadge(
                                          label: "VERIFIED",
                                          color: Colors.greenAccent,
                                        ),
                                        const Spacer(),
                                        IconButton(
                                          icon: Icon(
                                            isBookmarked
                                                ? Icons.bookmark_rounded
                                                : Icons
                                                    .bookmark_outline_rounded,
                                            color: project.accentColor,
                                          ),
                                          onPressed: () {
                                            setState(() {
                                              isBookmarked
                                                  ? _bookmarkedIds.remove(
                                                    project.id,
                                                  )
                                                  : _bookmarkedIds.add(
                                                    project.id,
                                                  );
                                            });
                                            HackZenToast.show(
                                              context,
                                              message:
                                                  isBookmarked
                                                      ? "Startup removed."
                                                      : "Startup added to watchtower.",
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                    trailing: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          "${(project.innovationScore * 10).toInt()}%",
                                          style: HackZenTypography.heading2
                                              .copyWith(
                                                fontSize: 18,
                                                color: project.accentColor,
                                              ),
                                        ),
                                        Text(
                                          "MATCH",
                                          style: HackZenTypography.label
                                              .copyWith(fontSize: 8),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                                .animate()
                                .fadeIn(delay: (index * 100).ms)
                                .slideY(begin: 0.1, end: 0);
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
