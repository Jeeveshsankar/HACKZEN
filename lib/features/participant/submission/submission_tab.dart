import 'package:flutter/material.dart';
import '../../../app/theme/typography.dart';
import '../../../core/widgets/hackzen_button.dart';
import '../../../core/widgets/hackzen_text_field.dart';
import '../../../app/theme/colors.dart';
import '../../../core/widgets/glass_card.dart';
import '../../../core/widgets/hackzen_toast.dart';
import '../../../core/services/backend_service.dart';
import '../../../core/models/project.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SubmissionTab extends StatefulWidget {
  const SubmissionTab({super.key});

  @override
  State<SubmissionTab> createState() => _SubmissionTabState();
}

class _SubmissionTabState extends State<SubmissionTab> {
  int _currentStep = 1;
  final int _totalSteps = 5;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _taglineController = TextEditingController();
  final TextEditingController _descController = TextEditingController();
  final TextEditingController _repoController = TextEditingController();
  final TextEditingController _demoController = TextEditingController();

  final List<String> _selectedTech = [];
  final List<String> _techOptions = [
    "Flutter",
    "Riverpod",
    "Firebase",
    "Go",
    "Python",
    "ML",
    "Web3",
    "Unity",
  ];

  void _nextStep() {
    if (_currentStep < _totalSteps) {
      setState(() => _currentStep++);
    } else {
      _handleSubmit();
    }
  }

  void _handleSubmit() {
    if (_nameController.text.isEmpty) {
      HackZenToast.show(
        context,
        message: "Project identity required.",
        color: Colors.orange,
      );
      setState(() => _currentStep = 1);
      return;
    }

    HackZenToast.show(
      context,
      message: "Deploying to submission server...",
      color: HackZenColors.cyan,
    );
    final newProject = Project(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: _nameController.text,
      description: _descController.text,
      hackathonId: "1",
      teamName: "Alpha Team",
      techStack: _selectedTech,
      repoUrl: _repoController.text,
      demoUrl: _demoController.text,
      submissionDate: DateTime.now(),
      accentColor: HackZenColors.violet,
    );

    Future.delayed(2.seconds, () {
      if (mounted) {
        backendService.submitProject(newProject);
        HackZenToast.show(
          context,
          message: "Submission Successful! Transaction ID: 0x4f...2a",
          icon: Icons.check_circle_rounded,
        );
        _clearControllers();
        setState(() => _currentStep = 1);
      }
    });
  }

  void _clearControllers() {
    _nameController.clear();
    _taglineController.clear();
    _descController.clear();
    _repoController.clear();
    _demoController.clear();
    _selectedTech.clear();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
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
                      "PROJECT SUBMISSION",
                      style: HackZenTypography.label.copyWith(
                        letterSpacing: 4,
                        color: HackZenColors.cyan,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Step $_currentStep of $_totalSteps",
                      style: HackZenTypography.heading2.copyWith(fontSize: 24),
                    ),
                  ],
                ),
                _buildStatusIndicator(),
              ],
            ),
            const SizedBox(height: 12),
            _buildProgressBar(),
            const SizedBox(height: 32),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: _buildStepContent(),
              ),
            ),
            const SizedBox(height: 24),
            _buildActionButtons(),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusIndicator() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.green.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.green.withValues(alpha: 0.3)),
      ),
      child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                "TRANSMITTING",
                style: HackZenTypography.label.copyWith(
                  fontSize: 9,
                  color: Colors.green,
                ),
              ),
            ],
          )
          .animate(onPlay: (c) => c.repeat())
          .fadeIn(duration: 1.seconds)
          .fadeOut(duration: 1.seconds),
    );
  }

  Widget _buildProgressBar() {
    return Row(
      children: List.generate(
        _totalSteps,
        (index) => Expanded(
          child: AnimatedContainer(
            duration: 400.ms,
            height: 6,
            margin: const EdgeInsets.symmetric(horizontal: 2),
            decoration: BoxDecoration(
              gradient:
                  index + 1 <= _currentStep
                      ? HackZenColors.primaryGradient
                      : null,
              color: index + 1 > _currentStep ? HackZenColors.glassHigh : null,
              borderRadius: BorderRadius.circular(3),
              boxShadow:
                  index + 1 == _currentStep
                      ? [
                        BoxShadow(
                          color: HackZenColors.cyan.withValues(alpha: 0.3),
                          blurRadius: 10,
                        ),
                      ]
                      : null,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStepContent() {
    return AnimatedSwitcher(
      duration: 500.ms,
      transitionBuilder:
          (child, animation) => FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.1, 0),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            ),
          ),
      child: _getStepContent(key: ValueKey(_currentStep)),
    );
  }

  Widget _getStepContent({required Key key}) {
    switch (_currentStep) {
      case 1:
        return Column(
          key: key,
          children: [
            HackZenTextField(
              label: "PROJECT IDENTITY",
              hint: "Antigravity OS",
              controller: _nameController,
              icon: Icons.rocket_launch_rounded,
            ),
            const SizedBox(height: 32),
            HackZenTextField(
              label: "CORE TAGLINE",
              hint: "The world's first autonomous IDE",
              controller: _taglineController,
              icon: Icons.bolt_rounded,
            ),
          ],
        );
      case 2:
        return Column(
          key: key,
          children: [
            HackZenTextField(
              label: "PROBLEM STATEMENT",
              hint: "Devs spend 80% time on boilerplate...",
              maxLines: 4,
              controller: _descController,
            ),
            const SizedBox(height: 32),
            HackZenTextField(
              label: "PROPOSED SOLUTION",
              hint: "Built-in agentic intelligence for real-time refactoring",
              maxLines: 3,
            ),
          ],
        );
      case 3:
        return Column(
          key: key,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "TECHNOLOGY STACK",
              style: HackZenTypography.label.copyWith(letterSpacing: 2),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children:
                  _techOptions.map((tech) {
                    final isSelected = _selectedTech.contains(tech);
                    return GestureDetector(
                      onTap:
                          () => setState(() {
                            isSelected
                                ? _selectedTech.remove(tech)
                                : _selectedTech.add(tech);
                          }),
                      child: AnimatedContainer(
                        duration: 200.ms,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color:
                              isSelected
                                  ? HackZenColors.violet.withValues(alpha: 0.2)
                                  : HackZenColors.glassMid,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color:
                                isSelected
                                    ? HackZenColors.violet
                                    : HackZenColors.glassBorder,
                          ),
                        ),
                        child: Text(
                          tech,
                          style: HackZenTypography.bodySmall.copyWith(
                            color:
                                isSelected
                                    ? Colors.white
                                    : HackZenColors.textMuted,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
            ),
          ],
        );
      case 4:
        return Column(
          key: key,
          children: [
            HackZenTextField(
              label: "REPOSITORY LINK",
              hint: "github.com/hackzen/antigravity",
              controller: _repoController,
              icon: Icons.code_rounded,
            ),
            const SizedBox(height: 32),
            HackZenTextField(
              label: "DEMO URL",
              hint: "vimeo.com/hackzen-demo",
              controller: _demoController,
              icon: Icons.play_circle_rounded,
            ),
          ],
        );
      case 5:
        return Column(
          key: key,
          children: [
            GlassCard(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const Icon(
                    Icons.verified_user_rounded,
                    color: HackZenColors.cyan,
                    size: 60,
                  ),
                  const SizedBox(height: 16),
                  Text("Ready for Review", style: HackZenTypography.heading2),
                  const SizedBox(height: 8),
                  Text(
                    "By clicking submit, you finalize your entry into the arena. No further changes can be made once transmitted.",
                    textAlign: TextAlign.center,
                    style: HackZenTypography.bodySmall.copyWith(
                      color: HackZenColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      default:
        return Container();
    }
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        if (_currentStep > 1)
          Expanded(
            flex: 2,
            child: HackZenButton(
              label: "PROTOCOL BACK",
              style: HackZenButtonStyle.secondary,
              height: 60,
              onTap: () => setState(() => _currentStep--),
            ),
          ),
        if (_currentStep > 1) const SizedBox(width: 16),
        Expanded(
          flex: 3,
          child: HackZenButton(
            label:
                _currentStep == _totalSteps
                    ? "INITIALIZE SUBMISSION"
                    : "CONTINUE SEQUENCE",
            height: 60,
            onTap: _nextStep,
          ),
        ),
      ],
    );
  }
}
