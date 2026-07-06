import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

abstract final class AppTextStyles {
  AppTextStyles._();

  static TextStyle heroTitle = GoogleFonts.allura(
    fontSize: 54.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.primary,
  );

  static TextStyle saveDate = GoogleFonts.cormorantGaramond(
    fontSize: 22.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.offWhite,
  );
  static TextStyle saveDate2 = GoogleFonts.cormorantGaramond(
    fontSize: 18.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.offWhite,
  );
  static TextStyle together = GoogleFonts.cormorantGaramond(
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.offWhite,
  );

  static TextStyle sectionTitle = GoogleFonts.cormorantGaramond(
    fontSize: 18.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.wedding,
  );

  static TextStyle weddingInvitation = GoogleFonts.cinzel(
    fontSize: 18.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.wedding,
  );
  static TextStyle invitationCard = GoogleFonts.cinzel(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.background,
  );
  static TextStyle date = GoogleFonts.cinzel(
    fontSize: 22.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );
  static TextStyle hall = GoogleFonts.greatVibes(
    fontSize: 35.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.white,
  );

  static TextStyle bodyLarge = GoogleFonts.cairo(
    fontSize: 18.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.offWhite,
  );
  static TextStyle bodyMedium = GoogleFonts.cairo(
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.offWhite,
  );

  static TextStyle bodySmall = GoogleFonts.cairo(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.grey,
  );

  static TextStyle countdownNumber = GoogleFonts.cormorantGaramond(
    fontSize: 36.sp,
    fontWeight: FontWeight.w700,
    color: AppColors.primary,
  );

  static TextStyle countdownLabel = GoogleFonts.cairo(
    fontSize: 13.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.offWhite,
  );

  static TextStyle verse = GoogleFonts.cairo(
    fontSize: 22.sp,
    height: 1.8,
    fontWeight: FontWeight.w600,
    color: AppColors.offWhite,
  );

  static TextStyle buttonText = GoogleFonts.cairo(
    fontSize: 16.sp,
    fontWeight: FontWeight.w700,
    color: AppColors.background,
  );
}