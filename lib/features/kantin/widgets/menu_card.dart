import 'package:flutter/material.dart';

import '../models/menu_kantin.dart';
import 'kantin_card.dart'; // untuk KantinColors

class MenuCard extends StatelessWidget {
  final MenuKantin menu;
  final bool isFavorit;
  final VoidCallback? onTap;
  final VoidCallback? onFavorit;

  const MenuCard({
    super.key,
    required this.menu,
    this.isFavorit = false,
    this.onTap,
    this.onFavorit,
  });

    static const _cokelat = KantinColors.cokelat;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        children: [
          SizedBox(
            height: 137,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildFoto(),
                const SizedBox(width: 14),
                Expanded(child: _buildInfo()),
              ],
            ),
          ),
          const SizedBox(height: 14),
          // garis pemisah tipis oranye
          Divider(
            height: 1,
            thickness: 1,
            color: KantinColors.oranye.withValues(alpha: 0.2),
          ),
          // jarak ke menu berikutnya
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildFoto() {
    return SizedBox(
      width: 105,
      height: 137,
      child: Stack(
        children: [
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                menu.gambar,
                fit: BoxFit.cover,
                // placeholder kalau foto belum ada
                errorBuilder: (_, _, _) => Container(
                  color: Colors.black12,
                  child: const Icon(Icons.restaurant,
                      color: Colors.black38, size: 32),
                ),
              ),
            ),
          ),
          // badge rating + tombol hati
          Positioned(
            top: 5,
            left: 5,
            child: Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        menu.rating.toStringAsFixed(1),
                        style: const TextStyle(fontSize: 10),
                      ),
                      const SizedBox(width: 2),
                      const Icon(Icons.star,
                          size: 11, color: Color(0xFFF6C84C)),
                    ],
                  ),
                ),
                const SizedBox(width: 4),
                GestureDetector(
                  onTap: onFavorit,
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isFavorit ? Icons.favorite : Icons.favorite_border,
                      size: 12,
                      color: KantinColors.oranye,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          menu.nama,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: _cokelat,
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          menu.deskripsi,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(color: _cokelat, fontSize: 12, height: 1.2),
        ),
        const Spacer(),
        Align(
          alignment: Alignment.centerRight,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              menu.hargaRupiah,
              style: const TextStyle(
                color: KantinColors.oranye,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }
}