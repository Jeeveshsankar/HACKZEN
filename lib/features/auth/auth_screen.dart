import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../app/theme/nebula_background.dart';
import '../../app/theme/colors.dart';
import '../../app/theme/typography.dart';
import '../../core/widgets/hackzen_button.dart';
import '../../core/widgets/hackzen_text_field.dart';
import '../../core/widgets/glass_card.dart';
import '../../core/widgets/hackzen_toast.dart';
import '../../core/services/backend_service.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final TextEditingController _phoneController = TextEditingController();
  bool _isOTPSent = false;
  bool _isLoading = false;

  void _handleSendOTP() async {
    final phone = _phoneController.text.trim();
    if (!backendService.verifyPhone(phone)) {
      HackZenToast.show(
        context,
        message: "Unauthorized node. Access denied.",
        color: Colors.redAccent,
      );
      return;
    }

    setState(() => _isLoading = true);
    await Future.delayed(1200.ms);
    if (!mounted) return;
    setState(() {
      _isLoading = false;
      _isOTPSent = true;
    });
    HackZenToast.show(
      context,
      message: "Security code beamed to $phone",
      icon: Icons.sensors_rounded,
    );
  }

  void _handleVerify() async {
    setState(() => _isLoading = true);
    await Future.delayed(1500.ms);
    if (!mounted) return;
    HackZenToast.show(
      context,
      message: "Authentication Matrix Validated.",
      icon: Icons.verified_user_rounded,
    );
    context.go('/role-selection');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NebulaBackground(
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isMobile = constraints.maxWidth < 900;
              if (isMobile) {
                return _buildMobileLayout();
              }
              return _buildDesktopLayout();
            },
          ),
        ),
      ),
    );
  }

  Widget _buildMobileLayout() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const _AuthLogo().animate().scale(
            curve: Curves.elasticOut,
            duration: 800.ms,
          ),
          const SizedBox(height: 48),
          AnimatedCrossFade(
            firstChild: _buildPhoneInput(isMobile: true),
            secondChild: _buildOTPInput(isMobile: true),
            crossFadeState:
                _isOTPSent
                    ? CrossFadeState.showSecond
                    : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 500),
          ),
          const SizedBox(height: 40),
          _SocialAuthSection().animate().fadeIn(delay: 600.ms),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      children: [
        Expanded(flex: 5, child: _BrandPanel()),
        Expanded(
          flex: 6,
          child: Center(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 500),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 60,
                  ),
                  child: AnimatedCrossFade(
                    firstChild: _buildPhoneInput(isMobile: false),
                    secondChild: _buildOTPInput(isMobile: false),
                    crossFadeState:
                        _isOTPSent
                            ? CrossFadeState.showSecond
                            : CrossFadeState.showFirst,
                    duration: const Duration(milliseconds: 600),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPhoneInput({required bool isMobile}) {
    return Column(
      crossAxisAlignment:
          isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Text(
          "SECURE ACCESS",
          style: HackZenTypography.label.copyWith(
            letterSpacing: 4,
            color: HackZenColors.cyan,
          ),
        ).animate().fadeIn().slideY(begin: 0.1, end: 0),
        const SizedBox(height: 16),
        Text(
          "Let's get you\nsigned in.",
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: HackZenTypography.heading1.copyWith(fontSize: 34),
        ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1, end: 0),
        const SizedBox(height: 40),
        HackZenTextField(
          label: "Mobile Number",
          hint: "10-digit number",
          icon: Icons.phone_android_rounded,
          controller: _phoneController,
          keyboardType: TextInputType.phone,
        ).animate().fadeIn(delay: 400.ms),
        const SizedBox(height: 24),
        HackZenButton(
          label: "Send OTP",
          width: double.infinity,
          height: 60,
          isLoading: _isLoading,
          onTap: _handleSendOTP,
        ).animate().fadeIn(delay: 600.ms).scale(begin: const Offset(0.9, 0.9)),
      ],
    );
  }

  Widget _buildOTPInput({required bool isMobile}) {
    return Column(
      crossAxisAlignment:
          isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            IconButton(
              onPressed: () => setState(() => _isOTPSent = false),
              icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
            ),
            const SizedBox(width: 8),
            Text("Go Back", style: HackZenTypography.bodySmall),
          ],
        ).animate().fadeIn(),
        const SizedBox(height: 24),
        Text(
          "VERIFICATION",
          style: HackZenTypography.label.copyWith(
            letterSpacing: 4,
            color: HackZenColors.amber,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          "Verify your identity.",
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: HackZenTypography.heading1.copyWith(fontSize: 34),
        ),
        const SizedBox(height: 40),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(4, (index) => _OTPBox(index: index)),
        ),
        const SizedBox(height: 40),
        HackZenButton(
          label: "Verify OTP",
          width: double.infinity,
          height: 60,
          isLoading: _isLoading,
          onTap: _handleVerify,
        ),
        const SizedBox(height: 24),
        Center(
          child: TextButton(
            onPressed:
                () => HackZenToast.show(context, message: "Code reshaped."),
            child: Text(
              "RESEND CODE",
              style: HackZenTypography.label.copyWith(
                color: HackZenColors.textMuted,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _BrandPanel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: HackZenColors.background.withValues(alpha: 0.3),
        border: Border(
          right: BorderSide(
            color: HackZenColors.glassBorder.withValues(alpha: 0.2),
          ),
        ),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(60.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const _AuthLogo().animate().scale(
                duration: 1.seconds,
                curve: Curves.elasticOut,
              ),
              const SizedBox(height: 48),
              Text(
                "WHERE IDEAS BECOME STARTUPS",
                textAlign: TextAlign.center,
                style: HackZenTypography.label.copyWith(
                  color: Colors.white,
                  letterSpacing: 6,
                  fontSize: 14,
                ),
              ).animate().fadeIn(delay: 400.ms),
              const SizedBox(height: 24),
              Text(
                "Join the global node of innovators. Build precisely. Scale fast.",
                textAlign: TextAlign.center,
                style: HackZenTypography.bodySmall.copyWith(
                  color: HackZenColors.textSecondary,
                ),
              ).animate().fadeIn(delay: 600.ms),
            ],
          ),
        ),
      ),
    );
  }
}

class _AuthLogo extends StatelessWidget {
  const _AuthLogo();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: HackZenColors.primaryGradient,
        boxShadow: [
          BoxShadow(
            color: HackZenColors.violet.withValues(alpha: 0.4),
            blurRadius: 30,
            spreadRadius: 2,
          ),
        ],
      ),
      child: const Center(
        child: Text(
          "HZ",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w900,
            color: Colors.black,
          ),
        ),
      ),
    );
  }
}

class _SocialAuthSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Divider(color: HackZenColors.glassBorder, thickness: 1),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "OR PROCEED WITH",
                style: HackZenTypography.label.copyWith(
                  color: HackZenColors.textMuted,
                  fontSize: 10,
                ),
              ),
            ),
            Expanded(
              child: Divider(color: HackZenColors.glassBorder, thickness: 1),
            ),
          ],
        ),
        const SizedBox(height: 40),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _SocialButton(
              icon: Icons.g_mobiledata_rounded,
              label: "Google",
              color: Colors.white,
            ),
            const SizedBox(width: 16),
            _SocialButton(
              icon: Icons.code_rounded,
              label: "GitHub",
              color: HackZenColors.violet,
            ),
          ],
        ),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _SocialButton({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      shadowColor: color,
      borderRadius: 16,
      onTap:
          () => HackZenToast.show(
            context,
            message: "$label OAuth Matrix Handshake Initiated...",
          ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(width: 12),
          Text(
            label,
            style: HackZenTypography.label.copyWith(
              color: Colors.white,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

class _OTPBox extends StatelessWidget {
  final int index;
  const _OTPBox({required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        color: HackZenColors.glassMid.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: HackZenColors.glassBorder),
      ),
      child: Center(
        child: TextField(
          textAlign: TextAlign.center,
          autofocus: index == 0,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          keyboardType: TextInputType.number,
          maxLength: 1,
          onChanged: (v) {
            if (v.isNotEmpty && index < 3) {
              FocusScope.of(context).nextFocus();
            }
          },
          decoration: const InputDecoration(
            counterText: "",
            border: InputBorder.none,
          ),
        ),
      ),
    ).animate().fadeIn(delay: (100 * index).ms).scale(delay: (100 * index).ms);
  }
}
