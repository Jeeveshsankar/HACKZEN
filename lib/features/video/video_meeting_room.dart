import 'package:flutter/material.dart';
import '../../app/theme/colors.dart';
import '../../app/theme/nebula_background.dart';
import '../../app/theme/typography.dart';

class VideoMeetingRoom extends StatelessWidget {
  final String teamName;
  const VideoMeetingRoom({super.key, required this.teamName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NebulaBackground(
        child: Stack(
          children: [
            Positioned(
              top: 100,
              left: 50,
              child: _VideoCircle(
                label: "Jeevesh",
                color: HackZenColors.violet,
              ),
            ),
            Positioned(
              top: 150,
              right: 40,
              child: _VideoCircle(label: "Sia", color: HackZenColors.cyan),
            ),
            Positioned(
              bottom: 250,
              left: 80,
              child: _VideoCircle(
                label: "Judge Alex",
                color: HackZenColors.judge,
              ),
            ),
            Positioned(
              bottom: 120,
              right: 24,
              child: Container(
                width: 120,
                height: 180,
                decoration: BoxDecoration(
                  color: HackZenColors.backgroundElevated,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: HackZenColors.violet),
                ),
                child: const Center(child: Text("You")),
              ),
            ),

            Positioned(
              bottom: 40,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _ControlBtn(icon: Icons.mic_rounded),
                  const SizedBox(width: 16),
                  _ControlBtn(icon: Icons.videocam_rounded),
                  const SizedBox(width: 16),
                  _ControlBtn(icon: Icons.call_end_rounded, color: Colors.red),
                ],
              ),
            ),

            Positioned(
              top: 60,
              left: 24,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "VIDEO Huddle",
                    style: HackZenTypography.label.copyWith(letterSpacing: 4),
                  ),
                  Text(teamName, style: HackZenTypography.heading1),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VideoCircle extends StatelessWidget {
  final String label;
  final Color color;
  const _VideoCircle({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withValues(alpha: 0.1),
            border: Border.all(color: color, width: 2),
            boxShadow: [
              BoxShadow(color: color.withValues(alpha: 0.3), blurRadius: 20),
            ],
          ),
          child: const Center(
            child: Icon(Icons.person_rounded, size: 50, color: Colors.white),
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: HackZenTypography.label),
      ],
    );
  }
}

class _ControlBtn extends StatelessWidget {
  final IconData icon;
  final Color? color;
  const _ControlBtn({required this.icon, this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        color: color ?? HackZenColors.glassMid,
        shape: BoxShape.circle,
        border: Border.all(color: HackZenColors.glassBorder),
      ),
      child: Icon(icon, color: Colors.white),
    );
  }
}
