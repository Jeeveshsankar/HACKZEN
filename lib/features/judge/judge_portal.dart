import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../app/theme/colors.dart';
import '../../app/theme/nebula_background.dart';
import '../../app/theme/typography.dart';
import '../../core/widgets/hackzen_card.dart';
import '../../core/widgets/hackzen_button.dart';
import '../../core/widgets/hackzen_progress.dart';
import '../../core/widgets/hackzen_toast.dart';
import '../../core/widgets/hackzen_bottom_sheet.dart';
import '../../core/providers/hackathon_provider.dart';
import '../../core/services/backend_service.dart';
import '../../core/models/project.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';

class JudgePortal extends ConsumerStatefulWidget {
  const JudgePortal({super.key});

  @override
  ConsumerState<JudgePortal> createState() => _JudgePortalState();
}

class _JudgePortalState extends ConsumerState<JudgePortal> {
  void _showScoringSheet(Project project) {
    double innovation = project.innovationScore / 10.0;
    double technical = project.technicalScore / 10.0;

    HackZenBottomSheet.show(
      context: context,
      title: "Score Entry Protocol",
      child: StatefulBuilder(
        builder: (context, setSheetState) {
          return Column(
            children: [
              Text(
                project.title.toUpperCase(),
                style: HackZenTypography.heading2.copyWith(
                  color: HackZenColors.judge,
                ),
              ),
              const SizedBox(height: 24),
              _ScoreSlider(
                label: "Innovation Matrix",
                value: innovation,
                onChanged: (v) => setSheetState(() => innovation = v),
              ),
              const SizedBox(height: 24),
              _ScoreSlider(
                label: "Technical Execution",
                value: technical,
                onChanged: (v) => setSheetState(() => technical = v),
              ),
              const SizedBox(height: 48),
              HackZenButton(
                label: "Transmit Final Score",
                width: double.infinity,
                height: 60,
                accentColor: HackZenColors.judge,
                onTap: () {
                  backendService.scoreProject(
                    project.id,
                    innovation * 10,
                    technical * 10,
                  );
                  Navigator.pop(context);
                  HackZenToast.show(
                    context,
                    message: "Scores locked for ${project.title}.",
                    icon: Icons.lock_rounded,
                  );
                },
              ),
              const SizedBox(height: 20),
            ],
          );
        },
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
                          "JUDGE PANEL",
                          style: HackZenTypography.label.copyWith(
                            letterSpacing: 4,
                            color: HackZenColors.judge,
                          ),
                        ),
                        Text(
                          "Judging Queue",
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
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: HackZenCard(
                                    accentColor:
                                        project.isJudged
                                            ? Colors.greenAccent
                                            : project.accentColor,
                                    title: project.title,
                                    subtitle: project.teamName,
                                    trailing:
                                        project.isJudged
                                            ? const Icon(
                                              Icons.check_circle_rounded,
                                              color: Colors.greenAccent,
                                            )
                                            : null,
                                    body: Column(
                                      children: [
                                        const SizedBox(height: 12),
                                        HackZenProgress(
                                          label: "Innovation",
                                          value: project.innovationScore / 10.0,
                                          color: project.accentColor,
                                        ),
                                        const SizedBox(height: 8),
                                        HackZenProgress(
                                          label: "Technical",
                                          value: project.technicalScore / 10.0,
                                          color: project.accentColor,
                                        ),
                                        const SizedBox(height: 24),
                                        HackZenButton(
                                          label:
                                              project.isJudged
                                                  ? "RE-ASSESS PROJECT"
                                                  : "INITIALIZE RATING",
                                          style:
                                              project.isJudged
                                                  ? HackZenButtonStyle.secondary
                                                  : HackZenButtonStyle.primary,
                                          width: double.infinity,
                                          accentColor: project.accentColor,
                                          onTap:
                                              () => _showScoringSheet(project),
                                        ),
                                      ],
                                    ),
                                  )
                                  .animate()
                                  .fadeIn(delay: (index * 100).ms)
                                  .slideX(begin: 0.1, end: 0),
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

class _ScoreSlider extends StatelessWidget {
  final String label;
  final double value;
  final ValueChanged<double> onChanged;

  const _ScoreSlider({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label.toUpperCase(),
              style: HackZenTypography.label.copyWith(
                fontSize: 10,
                color: HackZenColors.textMuted,
              ),
            ),
            Text(
              "${(value * 10).toStringAsFixed(1)} / 10",
              style: HackZenTypography.code.copyWith(color: Colors.white),
            ),
          ],
        ),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: HackZenColors.judge,
            inactiveTrackColor: HackZenColors.glassHigh,
            thumbColor: Colors.white,
            overlayColor: HackZenColors.judge.withValues(alpha: 0.2),
          ),
          child: Slider(value: value, onChanged: onChanged),
        ),
      ],
    );
  }
}
