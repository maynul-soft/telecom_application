import 'package:flutter/material.dart';
import 'package:telecom_project/core/color/app_colors.dart';

class CustomElevatedButtonTheme {
  static ElevatedButtonThemeData buttonStyle() {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.themColor,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
