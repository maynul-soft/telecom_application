import 'package:flutter/material.dart';
import 'package:telecom_project/core/color/app_colors.dart';

class CustomTextFormFieldTheme {
  static InputDecorationTheme get InputDecorationThemeData {
    return InputDecorationTheme(
      focusedBorder: UnderlineInputBorder(
        borderSide: BorderSide(color: Colors.black),
      ),
      enabledBorder: underLineBorder(),
      disabledBorder: underLineBorder(),
      errorBorder: underLineBorder(),
      border: underLineBorder(),
      activeIndicatorBorder: BorderSide(color: Colors.white),
    );
  }

  static UnderlineInputBorder underLineBorder() {
    return UnderlineInputBorder(
      borderSide: BorderSide(color: AppColors.themColor),
    );
  }
}
