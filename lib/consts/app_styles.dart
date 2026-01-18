import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppStyles {
  // Original style
  static const TextStyle textStyle16fontsizeandweightw400andcolorgrey =
      TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: Colors.grey);

  // Title Styles (20px)
  static TextStyle textStyle20w700colorBlack = GoogleFonts.dmSans(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: const Color(0xFF0C1A30),
  );

  static TextStyle textStyle20w500colorBlack = GoogleFonts.dmSans(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    color: const Color(0xFF0C1A30),
  );

  // Heading Styles (16px)
  static TextStyle textStyle16w500colorBlack = GoogleFonts.dmSans(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: const Color(0xFF0C1A30),
    letterSpacing: 0.06,
  );

  static TextStyle textStyle16w500colorWhite = GoogleFonts.dmSans(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: Colors.white,
  );

  // Body Styles (14px)
  static TextStyle textStyle14w500colorBlack = GoogleFonts.dmSans(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: const Color(0xFF0C1A30),
    letterSpacing: 0.20,
  );

  static TextStyle textStyle14w500colorWhite = GoogleFonts.dmSans(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: Colors.white,
  );

  static TextStyle textStyle14w400colorBlack = GoogleFonts.dmSans(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: const Color(0xFF0C1A30),
    height: 1.43,
  );

  static TextStyle textStyle14w400colorGrey = GoogleFonts.dmSans(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: const Color(0xFF838589),
  );

  // Small Styles (12px)
  static TextStyle textStyle12w400colorBlack = GoogleFonts.dmSans(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: const Color(0xFF0C1A30),
    height: 1.67,
  );

  static TextStyle textStyle12w400colorGrey = GoogleFonts.dmSans(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: const Color(0xFF838589),
    height: 1.67,
  );

  static TextStyle textStyle12w500colorBlue = GoogleFonts.dmSans(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: const Color(0xFF3669C9),
    height: 1.83,
    letterSpacing: 0.05,
  );

  static TextStyle textStyle12w500colorBlack = GoogleFonts.dmSans(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: const Color(0xFF0C1A30),
    height: 1.83,
    letterSpacing: 0.05,
  );

  static TextStyle textStyle12w700colorRed = GoogleFonts.dmSans(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: const Color(0xFFFE3A30),
    letterSpacing: 0.20,
  );

  static TextStyle textStyle12w700colorWhite = GoogleFonts.dmSans(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: Colors.white,
  );

  // Extra Small (10px)
  static TextStyle textStyle10w400colorBlack = GoogleFonts.dmSans(
    fontSize: 10,
    fontWeight: FontWeight.w400,
    color: const Color(0xFF0C1A30),
    letterSpacing: 0.20,
  );

  static TextStyle textStyle10w400colorGrey = GoogleFonts.dmSans(
    fontSize: 10,
    fontWeight: FontWeight.w400,
    color: const Color(0xFF838589),
    letterSpacing: 0.20,
  );

  static TextStyle textStyle10w500colorGrey = GoogleFonts.dmSans(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    color: const Color(0xFFC4C5C4),
    letterSpacing: 0.20,
  );

  // Colors
  static const Color primaryBlue = Color(0xFF3669C9);
  static const Color darkBlue = Color(0xFF0C1A30);
  static const Color lightGrey = Color(0xFFFAFAFA);
  static const Color grey = Color(0xFF838589);
  static const Color red = Color(0xFFFE3A30);
  static const Color green = Color(0xFF0ACF83);
  static const Color lightBlue = Color(0xFFE4F3EA);
  static const Color lightPurple = Color(0xFFF1EDFC);

  // Border Radius
  static const double borderRadius6 = 6;
  static const double borderRadius10 = 10;
  static const double borderRadius15 = 15;
  static const double borderRadius20 = 20;

  // Spacing
  static const double spacing4 = 4;
  static const double spacing8 = 8;
  static const double spacing10 = 10;
  static const double spacing12 = 12;
  static const double spacing15 = 15;
  static const double spacing16 = 16;
  static const double spacing20 = 20;
  static const double spacing24 = 24;
  static const double spacing25 = 25;
}
