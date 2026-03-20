import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../app/theme/colors.dart';
import '../../app/theme/nebula_background.dart';
import 'dashboard/participant_dashboard.dart';
import 'discovery/discovery_tab.dart';
import 'team/team_tab.dart';
import 'submission/submission_tab.dart';
import 'profile/profile_tab.dart';
import '../ai/hackbot_widget.dart';
import '../../core/providers/portal_provider.dart';

class ParticipantPortal extends ConsumerStatefulWidget {
  const ParticipantPortal({super.key});

  @override
  ConsumerState<ParticipantPortal> createState() => _ParticipantPortalState();
}

class _ParticipantPortalState extends ConsumerState<ParticipantPortal> {
  final List<Widget> _tabs = [
    const ParticipantDashboard(),
    const DiscoveryTab(),
    const TeamTab(),
    const SubmissionTab(),
    const ProfileTab(),
  ];

  @override
  Widget build(BuildContext context) {
    final currentIndex = ref.watch(participantTabIndexProvider);

    return Scaffold(
      extendBody: true,
      body: NebulaBackground(
        child: Stack(
          children: [
            IndexedStack(index: currentIndex, children: _tabs),
            const HackBotWidget(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(currentIndex),
    );
  }

  Widget _buildBottomNav(int currentIndex) {
    return Container(
      height: 80,
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: HackZenColors.backgroundElevated.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.4),
            blurRadius: 25,
            offset: const Offset(0, 12),
          ),
          BoxShadow(
            color: HackZenColors.violet.withValues(alpha: 0.05),
            blurRadius: 40,
            spreadRadius: -10,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavItem(
            icon: Icons.grid_view_rounded,
            label: "Home",
            isSelected: currentIndex == 0,
            onTap:
                () => ref.read(participantTabIndexProvider.notifier).state = 0,
          ),
          _NavItem(
            icon: Icons.explore_rounded,
            label: "Explore",
            isSelected: currentIndex == 1,
            onTap:
                () => ref.read(participantTabIndexProvider.notifier).state = 1,
          ),
          _NavItem(
            icon: Icons.group_work_rounded,
            label: "Team",
            isSelected: currentIndex == 2,
            onTap:
                () => ref.read(participantTabIndexProvider.notifier).state = 2,
          ),
          _NavItem(
            icon: Icons.rocket_rounded,
            label: "Submit",
            isSelected: currentIndex == 3,
            onTap:
                () => ref.read(participantTabIndexProvider.notifier).state = 3,
          ),
          _NavItem(
            icon: Icons.face_rounded,
            label: "Profile",
            isSelected: currentIndex == 4,
            onTap:
                () => ref.read(participantTabIndexProvider.notifier).state = 4,
          ),
        ],
      ),
    ).animate().slideY(
      begin: 1.0,
      end: 0.0,
      duration: 800.ms,
      curve: Curves.easeOutCubic,
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.symmetric(
          horizontal: isSelected ? 16 : 12,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color:
              isSelected
                  ? HackZenColors.violet.withValues(alpha: 0.15)
                  : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
                  icon,
                  color:
                      isSelected ? HackZenColors.cyan : HackZenColors.textMuted,
                  size: 26,
                )
                .animate(target: isSelected ? 1 : 0)
                .scale(begin: const Offset(1, 1), end: const Offset(1.1, 1.1)),
            if (isSelected)
              Container(
                margin: const EdgeInsets.only(top: 4),
                width: 4,
                height: 4,
                decoration: const BoxDecoration(
                  color: HackZenColors.cyan,
                  shape: BoxShape.circle,
                ),
              ).animate().fadeIn().scale(),
          ],
        ),
      ),
    );
  }
}
