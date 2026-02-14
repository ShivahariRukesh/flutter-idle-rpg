import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColor {
  static Color primaryColor = Color.fromRGBO(
    150,
    92,
    11,
    0.745,
  );
  static Color secondaryColor = Color.fromRGBO(
    23,
    23,
    22,
    0.729,
  );

  static Color titleColor = Color.fromRGBO(
    85,
    54,
    12,
    0.748,
  );
  static Color textColor = Color.fromRGBO(
    85,
    54,
    12,
    0.748,
  );
  static Color hightlightColor = Color.fromRGBO(
    85,
    54,
    12,
    0.748,
  );
}

// Some Google Fonts operations may internally access services that require the binding to exist.
// So Flutter complains because the binding wasn't initialized yet.

// Instead of creating the theme globally, wrap it inside a function so it's created after Flutter initializes:

// here i used function instead of just assignment like:
// ThemeData primaryTheme = ThemeData() (--Assignment Way--)
//so that the  theme creation will be delayed until runtime.
ThemeData Function() buildPrimaryTheme = () {
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColor.primaryColor,
    ),
    scaffoldBackgroundColor: AppColor.secondaryColor,

    appBarTheme: AppBarTheme(
      backgroundColor: AppColor.secondaryColor,
      foregroundColor: AppColor.primaryColor,
    ),

    textTheme: TextTheme(
      titleMedium: GoogleFonts.unifrakturMaguntia(
        fontSize: 30,
        letterSpacing: 4,
        fontWeight: FontWeight.bold,
      ),

      headlineMedium: GoogleFonts.cinzelDecorative(
        fontSize: 18,
        letterSpacing: 2,
        fontWeight: FontWeight.bold,
      ),

      bodyMedium: GoogleFonts.cinzelDecorative(
        fontSize: 14,
        letterSpacing: 1,
        fontWeight: FontWeight.w800,
      ),
    ),

    cardTheme: CardThemeData(
      color: AppColor.secondaryColor.withValues(alpha: 0.2),
      surfaceTintColor: Colors.transparent,
      elevation: 8,
      shape: RoundedRectangleBorder(),
      margin: EdgeInsets.only(bottom: 20),
    ),
  );
};
