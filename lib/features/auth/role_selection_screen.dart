import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../../app/theme/nebula_background.dart';
import '../../app/theme/colors.dart';
import '../../app/theme/typography.dart';
import '../../core/widgets/glass_card.dart';
import '../../core/widgets/hackzen_button.dart';

class RoleSelectionScreen extends StatefulWidget {
  const RoleSelectionScreen({super.key});

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen> {
  int? _selectedIndex;

  final List<RoleData> _roles = [
    RoleData(
      title: "Participant",
      description: "Build, learn, and grow your innovation.",
      icon: Icons.person_rounded,
      color: HackZenColors.participant,
    ),
    RoleData(
      title: "Organizer",
      description: "Host epic hackathons and manage events.",
      icon: Icons.business_rounded,
      color: HackZenColors.organizer,
    ),
    RoleData(
      title: "Judge",
      description: "Review projects and award breakthroughs.",
      icon: Icons.gavel_rounded,
      color: HackZenColors.judge,
    ),
    RoleData(
      title: "Mentor",
      description: "Guide teams with your domain expertise.",
      icon: Icons.psychology_rounded,
      color: HackZenColors.mentor,
    ),
    RoleData(
      title: "Investor",
      description: "Discover high-potential early startups.",
      icon: Icons.monetization_on_rounded,
      color: HackZenColors.investor,
    ),
    RoleData(
      title: "Sponsor",
      description: "Broaden your reach and support talent.",
      icon: Icons.stars_rounded,
      color: HackZenColors.sponsor,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isShort = size.height < 700;

    return Scaffold(
      body: NebulaBackground(
        child: SafeArea(
          child: Column(
            children: [
              SizedBox(height: isShort ? 20 : 40),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Column(
                  children: [
                    Text(
                      "WHO ARE YOU?",
                      style: HackZenTypography.label.copyWith(
                        letterSpacing: 4,
                        color: HackZenColors.cyan,
                      ),
                    ).animate().fadeIn().slideY(begin: -0.2, end: 0),
                    const SizedBox(height: 12),
                    Text(
                          "Choose your role",
                          style: HackZenTypography.heading1.copyWith(
                            fontSize: isShort ? 32 : 40,
                          ),
                          textAlign: TextAlign.center,
                        )
                        .animate()
                        .fadeIn(delay: 200.ms)
                        .slideY(begin: -0.2, end: 0),
                  ],
                ),
              ),
              SizedBox(height: isShort ? 20 : 40),
              Expanded(
                child: AnimationLimiter(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 10,
                    ),
                    physics: const BouncingScrollPhysics(),
                    itemCount: _roles.length,
                    itemBuilder: (context, index) {
                      return AnimationConfiguration.staggeredList(
                        position: index,
                        duration: const Duration(milliseconds: 600),
                        child: SlideAnimation(
                          verticalOffset: 30.0,
                          child: FadeInAnimation(
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: _RoleCard(
                                data: _roles[index],
                                isSelected: _selectedIndex == index,
                                onTap:
                                    () =>
                                        setState(() => _selectedIndex = index),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              Container(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      HackZenColors.background.withValues(alpha: 0.9),
                    ],
                  ),
                ),
                child: Column(
                  children: [
                    HackZenButton(
                      label: "Enter Hackathon Arena",
                      width: double.infinity,
                      height: 60,
                      accentColor:
                          _selectedIndex != null
                              ? _roles[_selectedIndex!].color
                              : null,
                      onTap:
                          _selectedIndex != null
                              ? () {
                                final role =
                                    _roles[_selectedIndex!].title.toLowerCase();
                                context.go('/$role');
                              }
                              : null,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "Secured by Blockchain Identity Protocol v2.1",
                      style: HackZenTypography.label.copyWith(
                        fontSize: 8,
                        color: HackZenColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.2, end: 0),
            ],
          ),
        ),
      ),
    );
  }
}

class RoleData {
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  RoleData({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}

class _RoleCard extends StatelessWidget {
  final RoleData data;
  final bool isSelected;
  final VoidCallback onTap;

  const _RoleCard({
    required this.data,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: onTap,
      shadowColor: data.color,
      borderRadius: 24,
      borderOpacity: isSelected ? 0.5 : 0.15,
      tint: isSelected ? 0.2 : 0.08,
      floatAnimation: isSelected,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: data.color.withValues(alpha: isSelected ? 0.2 : 0.1),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: data.color.withValues(alpha: isSelected ? 0.3 : 0.1),
              ),
            ),
            child: ShaderMask(
              shaderCallback:
                  (bounds) => LinearGradient(
                    colors: [data.color, data.color.withValues(alpha: 0.7)],
                  ).createShader(bounds),
              child: Icon(data.icon, size: 34, color: Colors.white),
            ),
          ),
          const SizedBox(width: 24),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  data.title,
                  style: HackZenTypography.heading2.copyWith(
                    fontSize: 19,
                    fontWeight: FontWeight.w900,
                    color:
                        isSelected ? Colors.white : HackZenColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  data.description,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: HackZenTypography.bodySmall.copyWith(
                    fontSize: 12,
                    color:
                        isSelected
                            ? Colors.white.withValues(alpha: 0.7)
                            : HackZenColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          if (isSelected)
            Icon(Icons.bolt_rounded, color: data.color, size: 28)
                .animate()
                .scale(duration: 400.ms, curve: Curves.easeOutBack)
                .shimmer(duration: 2.seconds),
        ],
      ),
    );
  }
}
