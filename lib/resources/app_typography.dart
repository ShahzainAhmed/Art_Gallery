import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTypography {
  // Light
  static TextStyle get kLight10 =>
      GoogleFonts.inter(fontSize: 10.sp, fontWeight: FontWeight.w400);

  static TextStyle get kLight12 =>
      GoogleFonts.inter(fontSize: 12.sp, fontWeight: FontWeight.w400);

  // Medium
  static TextStyle get kMedium12 =>
      GoogleFonts.inter(fontSize: 12.sp, fontWeight: FontWeight.w500);

  static TextStyle get kMedium14 =>
      GoogleFonts.inter(fontSize: 14.sp, fontWeight: FontWeight.w500);

  static TextStyle get kMedium22 =>
      GoogleFonts.playfairDisplay(fontSize: 22.sp, fontWeight: FontWeight.w500);

  static TextStyle get kMedium24 =>
      GoogleFonts.playfairDisplay(fontSize: 24.sp, fontWeight: FontWeight.w500);

  static TextStyle get kMedium26 =>
      GoogleFonts.playfairDisplay(fontSize: 26.sp, fontWeight: FontWeight.w500);
  // Bold
  static TextStyle get kBold14 =>
      GoogleFonts.playfairDisplay(fontSize: 14.sp, fontWeight: FontWeight.w600);

  static TextStyle get kBold22 =>
      GoogleFonts.playfairDisplay(fontSize: 22.sp, fontWeight: FontWeight.w600);

  static TextStyle get kBold24 =>
      GoogleFonts.playfairDisplay(fontSize: 24.sp, fontWeight: FontWeight.w600);

  static TextStyle get kBold30 =>
      GoogleFonts.playfairDisplay(fontSize: 30.sp, fontWeight: FontWeight.w600);

  static TextStyle get kBold42 =>
      GoogleFonts.playfairDisplay(fontSize: 42.sp, fontWeight: FontWeight.w600);

  // Extra Bold
  static TextStyle get kExtraBold16 =>
      GoogleFonts.playfairDisplay(fontSize: 16.sp, fontWeight: FontWeight.w700);

  static TextStyle get kExtraBold24 =>
      GoogleFonts.playfairDisplay(fontSize: 24.sp, fontWeight: FontWeight.w700);

  static TextStyle get kExtraBold30 =>
      GoogleFonts.playfairDisplay(fontSize: 30.sp, fontWeight: FontWeight.w700);
}
