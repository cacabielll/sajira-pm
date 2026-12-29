import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo Sajira
                Image.asset(
                  'assets/images/logo_sajira.png',
                  width: 170,
                ),
                const SizedBox(height: 16),

                // Tagline sesuai Frame 5 Figma
                const Text(
                  'Lapar Disela Kuliah?\nPesan Dari Mana Saja, Ambil Saat Sudah Siap!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 36),

                // Tombol Masuk (Oranye)
                SizedBox(
                  width: 210,
                  height: 46,
                  child: ElevatedButton(
                    onPressed: () {
                      // Nanti diarahkan ke LoginScreen
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: EdgeInsets.zero,
                    ),
                    child: const Text(
                      'Masuk',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Tombol Daftar (Peach)
                SizedBox(
                  width: 210,
                  height: 46,
                  child: ElevatedButton(
                    onPressed: () {
                      // Nanti diarahkan ke RegisterScreen
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.accentPeach,
                      foregroundColor: AppColors.primary,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: EdgeInsets.zero,
                    ),
                    child: const Text(
                      'Daftar',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}