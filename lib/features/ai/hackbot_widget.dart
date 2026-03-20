import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../app/theme/colors.dart';
import '../../app/theme/typography.dart';
import '../../core/widgets/glass_card.dart';
import '../../core/widgets/hackzen_toast.dart';

class HackBotWidget extends StatefulWidget {
  const HackBotWidget({super.key});

  @override
  State<HackBotWidget> createState() => _HackBotWidgetState();
}

class _HackBotWidgetState extends State<HackBotWidget> {
  bool _isOpen = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        if (_isOpen)
          Positioned(bottom: 180, right: 24, child: _buildAssistantPanel()),
        Positioned(bottom: 110, right: 24, child: _buildFab()),
      ],
    );
  }

  Widget _buildFab() {
    return GestureDetector(
      onTap: () => setState(() => _isOpen = !_isOpen),
      child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: HackZenColors.primaryGradient,
              boxShadow: [
                BoxShadow(
                  color: HackZenColors.violet.withValues(alpha: 0.5),
                  blurRadius: 25,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: const Icon(
              Icons.auto_awesome_rounded,
              color: Colors.black,
              size: 30,
            ),
          )
          .animate(target: _isOpen ? 1 : 0)
          .rotate(begin: 0, end: 0.125)
          .scale(begin: const Offset(1, 1), end: const Offset(1.1, 1.1)),
    );
  }

  Widget _buildAssistantPanel() {
    return GlassCard(
          width: 320,
          height: 480,
          padding: const EdgeInsets.all(20),
          borderRadius: 32,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: HackZenColors.violet.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.auto_awesome_rounded,
                      color: HackZenColors.violet,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    "HACKBOT AI",
                    style: HackZenTypography.label.copyWith(
                      letterSpacing: 2,
                      color: HackZenColors.violet,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(
                      Icons.close_rounded,
                      size: 20,
                      color: HackZenColors.textMuted,
                    ),
                    onPressed: () => setState(() => _isOpen = false),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  children: [
                    _buildBotMessage(
                      "Hello! I'm your AI Hackathon assistant. How can I help you build today?",
                    ),
                    const SizedBox(height: 24),
                    Text(
                      "SUGGESTIONS",
                      style: HackZenTypography.label.copyWith(
                        fontSize: 10,
                        color: HackZenColors.textMuted,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildActionChip(
                      "Generate Startup Idea",
                      Icons.lightbulb_outline,
                    ),
                    _buildActionChip(
                      "Refine Pitch Deck",
                      Icons.record_voice_over_outlined,
                    ),
                    _buildActionChip(
                      "Find Expert Mentors",
                      Icons.group_add_outlined,
                    ),
                    _buildActionChip(
                      "Review Event Rules",
                      Icons.gavel_outlined,
                    ),
                  ],
                ),
              ),
              const Divider(color: HackZenColors.glassBorder, height: 32),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: HackZenColors.glass,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: HackZenColors.glassBorder),
                ),
                child: Row(
                  children: [
                    const Expanded(
                      child: TextField(
                        style: TextStyle(fontSize: 14, color: Colors.white),
                        decoration: InputDecoration(
                          hintText: "Ask anything...",
                          hintStyle: TextStyle(color: HackZenColors.textMuted),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.send_rounded,
                        color: HackZenColors.cyan,
                        size: 20,
                      ),
                      onPressed:
                          () => HackZenToast.show(
                            context,
                            message: "Neural response in progress...",
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        )
        .animate()
        .scale(
          begin: const Offset(0.5, 0.5),
          end: const Offset(1, 1),
          curve: Curves.easeOutBack,
        )
        .fadeIn();
  }

  Widget _buildBotMessage(String text) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: HackZenColors.violet.withValues(alpha: 0.08),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(4),
          topRight: Radius.circular(20),
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
        border: Border.all(color: HackZenColors.violet.withValues(alpha: 0.1)),
      ),
      child: Text(
        text,
        style: HackZenTypography.bodySmall.copyWith(
          height: 1.5,
          color: Colors.white.withValues(alpha: 0.9),
        ),
      ),
    );
  }

  Widget _buildActionChip(String label, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap:
            () => HackZenToast.show(
              context,
              message: "Analyzing context for: $label",
            ),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: HackZenColors.glassMid.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: HackZenColors.glassBorder.withValues(alpha: 0.5),
            ),
          ),
          child: Row(
            children: [
              Icon(icon, size: 18, color: HackZenColors.cyan),
              const SizedBox(width: 12),
              Text(
                label,
                style: HackZenTypography.bodySmall.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              const Icon(
                Icons.chevron_right_rounded,
                size: 16,
                color: HackZenColors.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
