// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class AppColors {
  //  Primary Brand Color
  static const Color primary = Colors.green;

  //  Light Theme Colors
  static const Color lightBackground = Colors.white;
  static const Color lightText = Colors.black;

  //  Dark Theme Colors
  static const Color darkBackground = Color(0xFF1a2226);
  static const Color darkText = Colors.white;

  // Common Colors
  static const Color corePrimary = Color(0xFF324970);
  static const Color greyprimmary = Color(0xffA7A8A7);
  // these colors can be used in both themes
  static Color background(BuildContext context) {
    return Theme.of(context).brightness == Brightness.light
        ? Colors.white
        : Color(0xFF191b1c);
  }

  static Color shadowColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? Colors.white.withOpacity(0.1)
        : Colors.black.withOpacity(0.1);
  }
}
