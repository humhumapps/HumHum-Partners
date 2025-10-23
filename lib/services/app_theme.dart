import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:humhum_partner/misc/const.dart';

class AppTheme {
  ThemeData getTheme() {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: AppColors.primary,
      backgroundColor: AppColors.backgroundColor,
      scaffoldBackgroundColor: AppColors.backgroundColor,
      colorScheme: const ColorScheme.dark(primary: AppColors.accent, secondary: AppColors.accent),
      appBarTheme: const AppBarTheme(
          foregroundColor: AppColors.textColor,
          backgroundColor: AppColors.appBarColor,
          systemOverlayStyle: SystemUiOverlayStyle.light),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          primary: AppColors.accent,
          onPrimary: AppColors.primary,
          minimumSize: const Size(64, 56),
        ),
      ),
      floatingActionButtonTheme:
          const FloatingActionButtonThemeData(backgroundColor: AppColors.accent, foregroundColor: AppColors.primary),
      iconTheme: const IconThemeData().copyWith(color: Colors.white),
      textTheme: const TextTheme().apply(
        bodyColor: AppColors.textColor,
        displayColor: AppColors.textColor,
        fontFamily: Data.fontFamily,
      ),
      tabBarTheme: TabBarTheme(
        labelColor: AppColors.accent,
        unselectedLabelColor: AppColors.greyTextColor,
        labelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, fontFamily: Data.fontFamily),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.greyBackground,
        contentTextStyle: TextStyle(color: Colors.white, fontFamily: Data.fontFamily),
      ),
      textSelectionTheme: const TextSelectionThemeData(cursorColor: AppColors.accent),
      indicatorColor: AppColors.accent,
      fontFamily: Data.fontFamily,
      dialogTheme: const DialogTheme(
        shape: RoundedRectangleBorder(
          side: BorderSide(color: AppColors.accent),
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
      ),
    );
  }
}
