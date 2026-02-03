import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hourly/common/styles/app_border_radius.dart';
import 'package:hourly/common/styles/app_colors.dart';
import 'package:hourly/common/styles/app_spacing.dart';

class AppStyles {
  static const normalIconSize = 24;
  static const smallIconSize = 16;
  static const iconWeight = 2;

  static const EdgeInsets sPadding = EdgeInsets.all(AppSpacing.sSpacing);
  static const EdgeInsets mPadding = EdgeInsets.all(AppSpacing.mSpacing);
  static const EdgeInsets lPadding = EdgeInsets.all(AppSpacing.lSpacing);
  static const EdgeInsets xlPadding = EdgeInsets.all(AppSpacing.xlSpacing);
  static const EdgeInsets xxlPadding = EdgeInsets.all(AppSpacing.xxlSpacing);

  static const Duration animationsDuration = Duration(milliseconds: 200);
  static const Duration numbersAnimationsDuration = Duration(milliseconds: 400);

  static final textTheme = TextTheme(
    displayMedium: GoogleFonts.roboto(
      fontSize: 30,
      fontWeight: FontWeight.w700,
      color: AppColors.titleText,
    ),

    displaySmall: GoogleFonts.roboto(
      fontSize: 26,
      fontWeight: FontWeight.w700,
      color: AppColors.titleText,
    ),
    titleLarge: GoogleFonts.roboto(
      fontSize: 20,
      fontWeight: FontWeight.w700,
      color: AppColors.titleText,
    ),
    titleMedium: GoogleFonts.roboto(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
    ),
    bodyLarge: GoogleFonts.roboto(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: AppColors.textPrimary,
    ),
    labelLarge: GoogleFonts.roboto(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      color: AppColors.textSecondary,
    ),
  );

  static final subTheme = FlexSubThemesData(
    inputDecoratorRadius: AppBorderRadius.buttonRadiusValue,
    inputDecoratorIsFilled: true,
    inputDecoratorBorderType: FlexInputBorderType.outline,
    inputDecoratorUnfocusedHasBorder: false,

    cardRadius: AppBorderRadius.cardRadiusValue,
    dialogRadius: AppBorderRadius.cardRadiusValue,
  );
}
