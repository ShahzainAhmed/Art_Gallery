import 'package:art_galleryy/resources/app_colors.dart';
import 'package:flutter/material.dart';

class AppThemes {
  static final ThemeData defaultTheme = ThemeData(
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.kTransparentColor,
    ),
    scaffoldBackgroundColor: AppColors.kTransparentColor,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.kTransparentColor,
      surfaceTintColor: AppColors.kTransparentColor,
    ),
  );
}
