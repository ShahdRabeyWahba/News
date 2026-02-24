import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppStyles {
  static TextStyle medium20White = GoogleFonts.inter(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    color: AppColors.whiteColor,
  );
  static TextStyle medium20dark = GoogleFonts.inter(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    color: AppColors.blackColor,
  );
  static TextStyle medium14dark = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.darkColor,
  );
  static TextStyle medium14white = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.whiteColor,
  );
  static TextStyle medium24dark = GoogleFonts.inter(
    fontSize: 24,
    fontWeight: FontWeight.w500,
    color: AppColors.blackColor,
  );
  static TextStyle medium24white = GoogleFonts.inter(
    fontSize: 24,
    fontWeight: FontWeight.w500,
    color: AppColors.whiteColor,
  );
  
  // Added for compatibility with HomeDrawer and Fragments
  static TextStyle bold24white = medium24white.copyWith(fontWeight: FontWeight.bold);
  static TextStyle bold24black = medium24dark.copyWith(fontWeight: FontWeight.bold);
  static TextStyle bold20White = medium20White.copyWith(fontWeight: FontWeight.bold);
  static TextStyle bold20dark = medium20dark.copyWith(fontWeight: FontWeight.bold);
  static TextStyle bold24white_inter = bold24white; // Just in case
}
