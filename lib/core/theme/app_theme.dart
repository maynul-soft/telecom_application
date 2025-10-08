import 'package:flutter/material.dart';
import 'package:telecom_project/core/color/app_colors.dart';
import 'package:telecom_project/core/theme/custom_elevated_button_theme.dart';
import 'package:telecom_project/core/theme/custom_text_form_field_theme.dart';

class AppTheme {
  static ThemeData get themeData {
    return ThemeData(
      colorScheme: ColorScheme.fromSwatch(primarySwatch: AppColors.themColor),
      textTheme: TextTheme(),
      inputDecorationTheme: CustomTextFormFieldTheme.InputDecorationThemeData,
      elevatedButtonTheme: CustomElevatedButtonTheme.buttonStyle(),
    );
  }
}
