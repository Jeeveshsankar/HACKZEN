import 'package:flutter/material.dart';

class HackZenColors {
  static const background = Color(0xFF03030D);
  static const backgroundCard = Color(0xFF0D0D1F);
  static const backgroundElevated = Color(0xFF14142D);

  static const glass = Color(0x1AFFFFFF);
  static const glassMid = Color(0x26FFFFFF);
  static const glassHigh = Color(0x33FFFFFF);
  static const glassBorder = Color(0x2BFFFFFF);
  static const glassShimmer = Color(0x4DFFFFFF);

  static const violet = Color(0xFF8B80FF);
  static const cyan = Color(0xFF00FFDF);
  static const pink = Color(0xFFFF5E9D);
  static const amber = Color(0xFFFFD97A);
  static const sky = Color(0xFF5ED8FF);

  static const participant = Color(0xFF8B80FF);
  static const organizer = Color(0xFF00FFDF);
  static const judge = Color(0xFFFFD97A);
  static const mentor = Color(0xFF00F5D4);
  static const investor = Color(0xFFFF9F1C);
  static const sponsor = Color(0xFF5ED8FF);
  static const government = Color(0xFFA8DADC);
  static const ai = Color(0xFFF72585);
  static const smoke = Color(0xFF64748B);

  static const textPrimary = Color(0xFFFFFFFF);
  static const textSecondary = Color(0xFFA0A0C0);
  static const textMuted = Color(0xFF707095);

  static const primaryGradient = LinearGradient(
    colors: [violet, cyan],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const glassGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0x26FFFFFF), Color(0x0DFFFFFF)],
  );
}
