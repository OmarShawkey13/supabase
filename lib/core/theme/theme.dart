import "package:medical/core/theme/colors.dart";
import "package:medical/core/theme/text_styles.dart";
import "package:flutter/material.dart";

class AppTheme {
  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: ColorsManager.scaffoldBackgroundColor,
    appBarTheme: const AppBarTheme(
      backgroundColor: ColorsManager.scaffoldBackgroundColor,
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: ColorsManager.scaffoldBackgroundColor,
      dragHandleColor: ColorsManager.midnightBlue,
    ),
    dialogTheme: DialogThemeData(
      titleTextStyle: TextStylesManager.bold18.copyWith(
        color: ColorsManager.midnightBlue,
      ),
      contentTextStyle: TextStylesManager.regular16.copyWith(
        color: ColorsManager.midnightBlue.withValues(alpha: 0.8),
      ),
      backgroundColor: ColorsManager.scaffoldBackgroundColor,
    ),
  );

  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: ColorsManager.scaffoldBackgroundColorDark,
    appBarTheme: const AppBarTheme(
      backgroundColor: ColorsManager.scaffoldBackgroundColorDark,
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: ColorsManager.scaffoldBackgroundColorDark,
      dragHandleColor: ColorsManager.babyBlue,
    ),
    dialogTheme: DialogThemeData(
      titleTextStyle: TextStylesManager.bold18.copyWith(
        color: ColorsManager.babyBlue,
      ),
      contentTextStyle: TextStylesManager.regular16.copyWith(
        color: ColorsManager.babyBlue.withValues(alpha: 0.8),
      ),
      backgroundColor: ColorsManager.scaffoldBackgroundColorDark,
    ),
  );
}
