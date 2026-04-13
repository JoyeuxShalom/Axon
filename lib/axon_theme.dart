import 'package:flutter/material.dart';

/// Shared Axon / StrokeGuard visual tokens for consistent, readable screens.
abstract final class AxonColors {
  static const Color primaryRed = Color(0xFFD32F2F);
  static const Color navy = Color(0xFF0A1128);
  static const Color heading = Color(0xFF1A1C1E);
  static const Color bodyGrey = Color(0xFF607D8B);
  static const Color mutedGrey = Color(0xFF757575);
  static const Color pageBg = Color(0xFFF8F8F8);
  static const Color pageBgAlt = Color(0xFFF9F9F9);
  static const Color secondaryBtnBg = Color(0xFFF8EAEA);
  static const Color secondaryBtnBgStrong = Color(0xFFFFE4E6);
  static const Color iconPinkBg = Color(0xFFFFE4E8);
  static const Color footerNoteBg = Color(0xFFFFF5F5);
  static const Color borderLight = Color(0xFFE0E0E0);
  static const Color fieldFill = Color(0xFFFAFAFA);
  static const Color success = Color(0xFF2E7D32);
  static const Color cardGreyBg = Color(0xFFF5F5F5);
  static const Color resetScaffoldBg = Color(0xFF5A5A5A);
}

ThemeData axonTheme() {
  const seed = AxonColors.primaryRed;
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: seed,
      primary: AxonColors.primaryRed,
      surface: Colors.white,
    ),
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor: Colors.white,
      foregroundColor: AxonColors.heading,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        color: AxonColors.heading,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AxonColors.borderLight),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AxonColors.primaryRed, width: 1.5),
      ),
    ),
  );
}

InputDecoration axonFieldDecoration({
  required String hint,
  Widget? prefix,
  Widget? suffix,
}) {
  return InputDecoration(
    hintText: hint,
    hintStyle: TextStyle(color: Colors.blueGrey.shade300, fontSize: 15),
    prefixIcon: prefix != null
        ? Padding(
            padding: const EdgeInsets.only(left: 8, right: 4),
            child: prefix,
          )
        : null,
    prefixIconConstraints: const BoxConstraints(minWidth: 44, minHeight: 44),
    suffixIcon: suffix,
  );
}

Widget axonFieldLabel(String text) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(
      text,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: AxonColors.heading,
      ),
    ),
  );
}

ButtonStyle axonPrimaryButtonStyle() {
  return ElevatedButton.styleFrom(
    elevation: 2,
    shadowColor: Colors.black26,
    backgroundColor: AxonColors.primaryRed,
    foregroundColor: Colors.white,
    minimumSize: const Size.fromHeight(52),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
  );
}
