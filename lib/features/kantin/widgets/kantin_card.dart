import 'package:flutter/material.dart';
import 'package:sajira/theme/app_theme.dart';

import '../models/kantin.dart';

/// Alias ke warna tema tim, jadi file lain tidak perlu diubah banyak.
class KantinColors {
  static const kuning = AppColors.secondary;
  static const oranye = AppColors.primary;
  static const latar = AppColors.background;
  static const peach = AppColors.accentPeach;
  static const cokelat = AppColors.textPrimary;
}

/// Kartu kantin: panel oranye di kiri (nama + jam), foto di kanan.
class KantinCard extends StatelessWidget {
  final Kantin kantin;
  final VoidCallback? onTap;

  const KantinCard({super.key, required this.kantin, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 128,
        decoration: BoxDecoration(
          color: KantinColors.oranye,
          borderRadius: BorderRadius.circular(28),
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            // Dekorasi lingkaran kuning di kiri bawah
            Positioned(
              left: -14,
              bottom: -14,
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: KantinColors.kuning, width: 7),
                ),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(17, 0, 8, 0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          kantin.nama,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Buka: ${kantin.jamBuka}\nTutup: ${kantin.jamTutup}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            height: 1.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  width: 135,
                  height: double.infinity,
                  child: Image.asset(
                    kantin.gambar,
                    fit: BoxFit.cover,
                    // Placeholder kalau foto belum dimasukkan
                    errorBuilder: (_, _, _) => Container(
                      color: Colors.black12,
                      child: const Icon(Icons.storefront,
                          color: Colors.white70, size: 36),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}