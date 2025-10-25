import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:humhum_admin/misc/app_theme.dart';

class AppThemeService {
  ThemeData getTheme() {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: AppTheme.primary,
      scaffoldBackgroundColor: AppTheme.backgroundColor,
      colorScheme: const ColorScheme.dark(
          primary: AppTheme.accent, secondary: AppTheme.accent, background: AppTheme.backgroundColor),
      appBarTheme: const AppBarTheme(
          foregroundColor: AppTheme.textColor,
          backgroundColor: AppTheme.appBarColor,
          systemOverlayStyle: SystemUiOverlayStyle.light),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppTheme.accent,
          foregroundColor: AppTheme.primary,
          minimumSize: const Size(64, 56),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: AppTheme.accent, foregroundColor: AppTheme.primary),
      iconTheme: const IconThemeData().copyWith(color: Colors.white),
      textTheme: const TextTheme().apply(
        bodyColor: AppTheme.textColor,
        displayColor: AppTheme.textColor,
        fontFamily: AppTheme.fontFamily,
      ),
      tabBarTheme: TabBarTheme(
        labelColor: AppTheme.accent,
        unselectedLabelColor: AppTheme.greyTextColor,
        labelStyle: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            fontFamily: AppTheme.fontFamily),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppTheme.greyBackground,
        contentTextStyle:
            TextStyle(color: Colors.white, fontFamily: AppTheme.fontFamily),
      ),
      textSelectionTheme:
          const TextSelectionThemeData(cursorColor: AppTheme.accent),
      indicatorColor: AppTheme.accent,
      fontFamily: AppTheme.fontFamily,
      dialogTheme: const DialogTheme(
        shape: RoundedRectangleBorder(
          side: BorderSide(color: AppTheme.accent),
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
      ),
    );
  }
}
