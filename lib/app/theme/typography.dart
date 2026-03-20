import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';

class HackZenTypography {
  static TextStyle get brandHero => GoogleFonts.outfit(
    fontSize: 80,
    fontWeight: FontWeight.w900,
    letterSpacing: -4,
    height: 1.0,
    color: HackZenColors.textPrimary,
  );

  static TextStyle get heading1 => GoogleFonts.outfit(
    fontSize: 48,
    fontWeight: FontWeight.w800,
    letterSpacing: -1.5,
    height: 1.2,
    color: HackZenColors.textPrimary,
  );

  static TextStyle get heading2 => GoogleFonts.outfit(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    letterSpacing: -1,
    height: 1.25,
    color: HackZenColors.textPrimary,
  );

  static TextStyle get bodyLarge => GoogleFonts.outfit(
    fontSize: 18,
    fontWeight: FontWeight.w400,
    height: 1.6,
    color: HackZenColors.textPrimary,
  );

  static TextStyle get bodyMedium => GoogleFonts.outfit(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.6,
    color: HackZenColors.textSecondary,
  );

  static TextStyle get bodySmall => GoogleFonts.outfit(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: HackZenColors.textMuted,
  );

  static TextStyle get label => GoogleFonts.spaceMono(
    fontSize: 12,
    fontWeight: FontWeight.bold,
    letterSpacing: 1.2,
    height: 1.4,
    color: HackZenColors.violet,
  );

  static TextStyle get code => GoogleFonts.jetBrainsMono(
    fontSize: 13,
    height: 1.5,
    color: HackZenColors.sky,
  );

  static TextStyle get caption => GoogleFonts.outfit(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: HackZenColors.textMuted,
  );
}
