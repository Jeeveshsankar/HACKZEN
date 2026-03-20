import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../app/theme/colors.dart';
import '../../app/theme/nebula_background.dart';
import '../../app/theme/typography.dart';
import '../../core/widgets/hackzen_card.dart';
import '../../core/widgets/hackzen_badge.dart';
import '../../core/widgets/hackzen_button.dart';
import '../../core/widgets/hackzen_toast.dart';
import '../../core/widgets/hackzen_bottom_sheet.dart';
import '../../core/providers/hackathon_provider.dart';
import '../../core/services/backend_service.dart';
import '../../core/models/user_model.dart';
import 'package:go_router/go_router.dart';

class OrganizerPortal extends ConsumerStatefulWidget {
  const OrganizerPortal({super.key});

  @override
  ConsumerState<OrganizerPortal> createState() => _OrganizerPortalState();
}

class _OrganizerPortalState extends ConsumerState<OrganizerPortal> {
  int _currentIndex = 0;
  bool _isSubmissionsLocked = false;

  void _lockSubmissions() {
    setState(() => _isSubmissionsLocked = !_isSubmissionsLocked);
    final status = _isSubmissionsLocked ? "LOCKED" : "OPENED";
    backendService.broadcastAlert("SUBMISSION_PORTAL_$status");
    HackZenToast.show(
      context,
      message: "Global Protocol Updated: Portal $status",
      color: _isSubmissionsLocked ? Colors.redAccent : Colors.greenAccent,
      icon: _isSubmissionsLocked ? Icons.lock_rounded : Icons.lock_open_rounded,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NebulaBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                _buildHeader(),
                const SizedBox(height: 32),
                _buildTabSwitcher(),
                const SizedBox(height: 32),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: 400.ms,
                    child: _buildContent(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "ORGANIZER CONTROL",
              style: HackZenTypography.label.copyWith(
                letterSpacing: 4,
                color: HackZenColors.organizer,
              ),
            ),
            Text("DevFest 2026", style: HackZenTypography.heading1),
          ],
        ),
        IconButton(
          icon: const Icon(Icons.logout_rounded, color: Colors.white70),
          onPressed: () => context.go('/role-selection'),
        ),
      ],
    );
  }

  Widget _buildTabSwitcher() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _TabItem(
            label: "Overview",
            isSelected: _currentIndex == 0,
            onTap: () => setState(() => _currentIndex = 0),
          ),
          _TabItem(
            label: "Talent Pool",
            isSelected: _currentIndex == 1,
            onTap: () => setState(() => _currentIndex = 1),
          ),
          _TabItem(
            label: "Logistics",
            isSelected: _currentIndex == 2,
            onTap: () => setState(() => _currentIndex = 2),
          ),
          _TabItem(
            label: "Archives",
            isSelected: _currentIndex == 3,
            onTap: () => setState(() => _currentIndex = 3),
          ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    switch (_currentIndex) {
      case 0:
        return _buildOverview();
      case 1:
        return _buildParticipants();
      case 2:
        return _buildLogistics();
      case 3:
        return _buildSecurity();
      default:
        return Container();
    }
  }

  Widget _buildOverview() {
    final hackathons = ref.watch(hackathonsProvider).value ?? [];
    final active = hackathons.isNotEmpty ? hackathons.first : null;
    return ListView(
      physics: const BouncingScrollPhysics(),
      children: [
        HackZenCard(
          accentColor: HackZenColors.organizer,
          title: "System Synchronization",
          subtitle: active != null ? active.title : "Syncing...",
          body: Column(
            children: [
              const SizedBox(height: 12),
              LinearProgressIndicator(
                value: active?.progress ?? 0,
                color: HackZenColors.organizer,
                backgroundColor: HackZenColors.organizer.withValues(alpha: 0.1),
                minHeight: 8,
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Global Pulse", style: HackZenTypography.caption),
                  Text(
                    "${((active?.progress ?? 0) * 100).toInt()}% Sync",
                    style: HackZenTypography.code.copyWith(
                      color: HackZenColors.organizer,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: HackZenCard(
                title: "Active Teams",
                subtitle: "412 Units",
                accentColor: HackZenColors.cyan,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: HackZenCard(
                title: "Queue",
                subtitle: "102 Nodes",
                accentColor: HackZenColors.amber,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        HackZenButton(
          label: "Broadcast System Alert",
          icon: Icons.campaign_rounded,
          width: double.infinity,
          height: 60,
          onTap: () {
            backendService.broadcastAlert("SYSTEM_MAINTENANCE_SCHEDULED");
            HackZenToast.show(
              context,
              message: "Emergency broadcast signal initialized.",
            );
          },
        ),
      ],
    );
  }

  Widget _buildParticipants() {
    final talentsAsync = ref.watch(talentsStreamProvider);

    return talentsAsync.when(
      data:
          (talents) => ListView.builder(
            physics: const BouncingScrollPhysics(),
            itemCount: talents.length,
            itemBuilder: (context, index) {
              final user = talents[index];
              final isFlagged = user.status == NodeStatus.flagged;
              final isPending = user.status == NodeStatus.pending;
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: HackZenCard(
                  onTap: () => _showParticipantDetail(user),
                  title: user.name,
                  subtitle: user.role,
                  accentColor:
                      isFlagged
                          ? Colors.redAccent
                          : (isPending
                              ? Colors.orange
                              : HackZenColors.organizer),
                  trailing: HackZenBadge(
                    label: user.status.name.toUpperCase(),
                    color:
                        isFlagged
                            ? Colors.redAccent
                            : (isPending ? Colors.orange : Colors.greenAccent),
                  ),
                ),
              );
            },
          ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, r) => Text("Error: $e"),
    );
  }

  void _showParticipantDetail(TalentNode user) {
    HackZenBottomSheet.show(
      context: context,
      title: "Node Identity",
      child: Column(
        children: [
          Icon(Icons.account_circle_rounded, size: 80, color: user.color),
          const SizedBox(height: 16),
          Text(user.name, style: HackZenTypography.heading2),
          Text(user.role, style: HackZenTypography.bodySmall),
          const SizedBox(height: 32),
          Row(
            children: [
              Expanded(
                child: HackZenButton(
                  label: "Flag Node",
                  style: HackZenButtonStyle.secondary,
                  onTap: () {
                    backendService.verifyTalent(user.id, NodeStatus.flagged);
                    Navigator.pop(context);
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: HackZenButton(
                  label: "Verify",
                  accentColor: Colors.greenAccent,
                  onTap: () {
                    backendService.verifyTalent(user.id, NodeStatus.verified);
                    Navigator.pop(context);
                    HackZenToast.show(
                      context,
                      message: "${user.name} has been verified.",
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

  Widget _buildLogistics() {
    return ListView(
      children: [
        _LogisticsTile(
          label: "Cluster Load",
          value: "42%",
          icon: Icons.storage_rounded,
          color: HackZenColors.cyan,
        ),
        _LogisticsTile(
          label: "Arena Budget",
          value: r"$12.4k",
          icon: Icons.wallet_rounded,
          color: HackZenColors.smoke,
        ),
        _LogisticsTile(
          label: "Expert Nodes",
          value: "18/25",
          icon: Icons.psychology_rounded,
          color: HackZenColors.violet,
        ),
      ],
    );
  }

  Widget _buildSecurity() {
    return Column(
      children: [
        HackZenCard(
          title: "Submission Protocol",
          subtitle:
              _isSubmissionsLocked
                  ? "All entry ports are SHUT"
                  : "Data uplink active",
          body: Column(
            children: [
              const SizedBox(height: 24),
              HackZenButton(
                label:
                    _isSubmissionsLocked
                        ? "ENABLE UPLINK"
                        : "DEPLOY KILLSWITCH",
                accentColor:
                    _isSubmissionsLocked
                        ? Colors.greenAccent
                        : Colors.redAccent,
                width: double.infinity,
                onTap: _lockSubmissions,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _LogisticsTile extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _LogisticsTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: HackZenCard(
        accentColor: color,
        title: label,
        subtitle: value,
        trailing: Icon(icon, color: color),
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _TabItem({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: 300.ms,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? HackZenColors.organizer : HackZenColors.glassMid,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color:
                isSelected
                    ? HackZenColors.organizer
                    : HackZenColors.glassBorder,
          ),
        ),
        child: Text(
          label,
          style: HackZenTypography.label.copyWith(
            color: isSelected ? Colors.black : Colors.white,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
