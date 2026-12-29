import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color primary = Color(
    0xFFE95322,
  ); // Oranye: tombol utama, tab aktif, harga
  static const Color secondary = Color(
    0xFFF5CB58,
  ); // Kuning: header & identitas merek
  static const Color accentPeach = Color(
    0xFFFFDECF,
  ); // Peach: tombol sekunder, tab nonaktif
  static const Color accentNav = Color(
    0xFFFF4500,
  ); // Oranye terang: tombol tengah bottom nav

  static const Color background = Color(0xFFF8F8F8); // Latar area konten
  static const Color surface = Color(0xFFFFFFFF); // Bottom nav, modal, panel
  static const Color inputField = Color(0xFFF3E9B5); // Latar kolom isian

  static const Color textPrimary = Color(0xFF391713); // Teks judul dan isi
  static const Color textSecondary = Color(
    0xFF7C7C7C,
  ); // Placeholder & keterangan
  static const Color error = Color(0xFFE95322); // Error / peringatan
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      fontFamily: GoogleFonts.leagueSpartan().fontFamily,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        surface: AppColors.surface,
        error: AppColors.error,
      ),
      textTheme: ThemeData.light().textTheme.apply(
        fontFamily: GoogleFonts.leagueSpartan().fontFamily,
        bodyColor: AppColors.textPrimary,
        displayColor: AppColors.textPrimary,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.secondary,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.leagueSpartan(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          textStyle: GoogleFonts.leagueSpartan(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.inputField,
        hintStyle: GoogleFonts.leagueSpartan(
          color: AppColors.textSecondary,
          fontSize: 15,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),
    );
  }
}
