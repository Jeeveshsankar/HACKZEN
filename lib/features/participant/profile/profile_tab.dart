import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../app/theme/typography.dart';
import '../../../core/widgets/hackzen_card.dart';
import '../../../core/widgets/hackzen_avatar.dart';
import '../../../app/theme/colors.dart';
import '../../../core/widgets/hackzen_button.dart';
import '../../../core/widgets/hackzen_toast.dart';
import '../../../core/widgets/hackzen_bottom_sheet.dart';
import '../../../core/widgets/hackzen_text_field.dart';
import '../../../core/widgets/glass_card.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  String _userName = "JEEVESH M.";
  String _userBio = "Senior Flutter Architect @ NeoState";

  void _editProfile() {
    HackZenBottomSheet.show(
      context: context,
      title: "Update Identity",
      child: Column(
        children: [
          HackZenTextField(
            label: "Display Name",
            hint: _userName,
            onChanged: (v) => _userName = v,
          ),
          const SizedBox(height: 24),
          HackZenTextField(
            label: "Professional Bio",
            hint: _userBio,
            onChanged: (v) => _userBio = v,
          ),
          const SizedBox(height: 32),
          HackZenButton(
            label: "Dsync & Save",
            width: double.infinity,
            onTap: () {
              setState(() {});
              Navigator.pop(context);
              HackZenToast.show(
                context,
                message: "Profile synchronized with global node.",
              );
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SizedBox(height: 40),
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                const HackZenAvatar(
                  size: 110,
                  ringColor: HackZenColors.violet,
                  isOnline: true,
                ),
                GestureDetector(
                  onTap:
                      () => HackZenToast.show(
                        context,
                        message: "Camera protocol engaged.",
                      ),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: HackZenColors.violet,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.edit_rounded,
                      size: 16,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ).animate().scale(curve: Curves.elasticOut, duration: 800.ms),
            const SizedBox(height: 24),
            Text(
              _userName,
              style: HackZenTypography.brandHero.copyWith(fontSize: 32),
            ),
            Text(
              _userBio,
              style: HackZenTypography.bodySmall.copyWith(
                color: HackZenColors.textSecondary,
              ),
            ),
            const SizedBox(height: 32),
            _buildStatsGrid(),
            const SizedBox(height: 24),
            _buildHackPassport(context),
            const SizedBox(height: 24),
            _buildActionSection(),
            const SizedBox(height: 120),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsGrid() {
    return Row(
      children: [
        Expanded(
          child: _ProfileStatCard(
            label: "XP",
            value: "14.2k",
            color: HackZenColors.cyan,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _ProfileStatCard(
            label: "GLOBAL RANK",
            value: "#128",
            color: HackZenColors.amber,
          ),
        ),
      ],
    );
  }

  Widget _buildHackPassport(BuildContext context) {
    return HackZenCard(
      accentColor: HackZenColors.violet,
      title: "HACKPASSPORT V4.2",
      subtitle: "Secured by Decentralized Identity",
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _PassportStat(label: "Badges", value: "12"),
              _PassportStat(label: "Commits", value: "2.5k"),
              _PassportStat(label: "Endorsed", value: "48"),
            ],
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              Expanded(
                child: HackZenButton(
                  label: "Export PDF",
                  style: HackZenButtonStyle.secondary,
                  icon: Icons.download_rounded,
                  onTap:
                      () => HackZenToast.show(
                        context,
                        message: "Generating secure PDF bundle...",
                      ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: HackZenButton(
                  label: "Share ID",
                  icon: Icons.qr_code_rounded,
                  onTap:
                      () => HackZenToast.show(
                        context,
                        message: "Displaying personal matrix QR.",
                      ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionSection() {
    return Column(
      children: [
        _ProfileSettingTile(
          label: "Account Encryption",
          icon: Icons.lock_rounded,
          status: "AES-256",
          onTap:
              () => HackZenToast.show(
                context,
                message: "Decentralized keys rotated.",
              ),
        ),
        _ProfileSettingTile(
          label: "Node Connection",
          icon: Icons.vibration_rounded,
          status: "Active",
          onTap:
              () => HackZenToast.show(
                context,
                message: "Pinguing global latency: 24ms",
              ),
        ),
        _ProfileSettingTile(
          label: "Identity Metadata",
          icon: Icons.fingerprint_rounded,
          status: "Verified",
          onTap: _editProfile,
        ),
        const SizedBox(height: 24),
        HackZenButton(
          label: "INITIATE LOGOUT SEQUENCE",
          style: HackZenButtonStyle.secondary,
          accentColor: Colors.redAccent,
          width: double.infinity,
          onTap:
              () => HackZenToast.show(
                context,
                message: "Session termination restricted in demo.",
                color: Colors.red,
              ),
        ),
      ],
    );
  }
}

class _ProfileStatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _ProfileStatCard({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.symmetric(vertical: 20),
      shadowColor: color,
      child: Column(
        children: [
          Text(
            value,
            style: HackZenTypography.heading2.copyWith(
              color: color,
              fontSize: 24,
            ),
          ),
          Text(
            label,
            style: HackZenTypography.label.copyWith(
              fontSize: 10,
              color: HackZenColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class _PassportStat extends StatelessWidget {
  final String label;
  final String value;
  const _PassportStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: HackZenTypography.heading2.copyWith(
            color: Colors.white,
            fontSize: 20,
          ),
        ),
        Text(
          label,
          style: HackZenTypography.label.copyWith(
            fontSize: 10,
            color: HackZenColors.textMuted,
          ),
        ),
      ],
    );
  }
}

class _ProfileSettingTile extends StatelessWidget {
  final String label;
  final IconData icon;
  final String status;
  final VoidCallback onTap;

  const _ProfileSettingTile({
    required this.label,
    required this.icon,
    required this.status,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: HackZenCard(
        onTap: onTap,
        title: label,
        subtitle: status,
        trailing: Icon(icon, color: HackZenColors.textMuted, size: 20),
      ),
    );
  }
}
