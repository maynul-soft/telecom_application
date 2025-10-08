import 'package:flutter/material.dart';

class AppColors {
  static final Color _themColor = const Color(0xFF0082E0);

  static MaterialColor themColor = getMaterialColor(_themColor);

  static MaterialColor getMaterialColor(Color color) {
    final int red = color.red;
    final int green = color.green;
    final int blue = color.blue;

    final Map<int, Color> shades = {
      50: Color.fromRGBO(red, green, blue, .01),
      100: Color.fromRGBO(red, green, blue, .02),
      200: Color.fromRGBO(red, green, blue, .03),
      300: Color.fromRGBO(red, green, blue, .04),
      400: Color.fromRGBO(red, green, blue, .05),
      500: Color.fromRGBO(red, green, blue, .06),
      600: Color.fromRGBO(red, green, blue, .07),
      700: Color.fromRGBO(red, green, blue, .08),
      800: Color.fromRGBO(red, green, blue, .09),
      900: Color.fromRGBO(red, green, blue, 1),
    };

    return MaterialColor(color.value, shades);
  }
}
