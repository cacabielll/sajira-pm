import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../screens/detail_menu.dart';
import 'jira_chat.dart';

BoxDecoration _cardDecor([double radius = 16]) => BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(radius),
  boxShadow: const [
    BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
  ],
);

Widget _badgeHarga(String harga, {double fontSize = 11}) => Positioned(
  right: 0,
  bottom: 8,
  child: Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
    decoration: const BoxDecoration(
      color: AppColors.primary,
      borderRadius: BorderRadius.horizontal(left: Radius.circular(8)),
    ),
    child: Text(
      harga,
      style: TextStyle(
        color: Colors.white,
        fontSize: fontSize,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),
);

// 1. HEADER GRADASI + SEARCH BAR AKTIF
class DashboardHeader extends StatelessWidget {
  final ValueChanged<String> onSearch;
  const DashboardHeader({super.key, required this.onSearch});

  @override
  Widget build(BuildContext context) {
    const aksi = [
      (Icons.shopping_cart_outlined, 'Menuju halaman Keranjang'),
      (Icons.favorite_border, 'Menu Favorit'),
      (Icons.notifications_none, 'Notifikasi Pesanan'),
    ];
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 48, 20, 24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.secondary, AppColors.primary],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 40,
                  padding: const EdgeInsets.only(left: 16, right: 6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          onChanged: onSearch,
                          decoration: const InputDecoration(
                            hintText: 'Cari menu (misal: Ayam, Nasi...)',
                            filled: false,
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                      ),
                      const CircleAvatar(
                        radius: 14,
                        backgroundColor: AppColors.primary,
                        child: Icon(Icons.tune, color: Colors.white, size: 16),
                      ),
                    ],
                  ),
                ),
              ),
              for (final item in aksi) ...[
                const SizedBox(width: 7),
                GestureDetector(
                  onTap: () =>
                      ScaffoldMessenger.of(context)
                          .showSnackBar(SnackBar(content: Text(item.$2))),
                  child: CircleAvatar(
                    radius: 17,
                    backgroundColor: Colors.white,
                    child: Icon(item.$1, color: AppColors.primary, size: 19),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 18),
          const Text(
            'Selamat Pagi',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const Text(
            'Saatnya Memulai Harimu dengan Seporsi Kenikmatan!',
            style: TextStyle(fontSize: 13, color: Colors.white),
          ),
        ],
      ),
    );
  }
}

// 2. TRACKER STREAK MINGGUAN
class StreakTrackerRow extends StatelessWidget {
  const StreakTrackerRow({super.key});

  @override
  Widget build(BuildContext context) {
    const streak = [
      ('Senin', '9', 'done'),
      ('Selasa', '10', 'done'),
      ('Rabu', '11', 'done'),
      ('Kamis', '12', 'today'),
      ("Jum'at", '13', 'next'),
      ('Sabtu', '14', 'next'),
      ('Minggu', '15', 'next'),
    ];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: streak.map((s) {
        final isDone = s.$3 == 'done', isToday = s.$3 == 'today';
        return Column(
          children: [
            Text(
              s.$1,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isToday ? FontWeight.bold : FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDone
                    ? AppColors.primary
                    : (isToday ? Colors.white : AppColors.accentPeach),
                border: isToday
                    ? Border.all(color: AppColors.primary, width: 1.8)
                    : null,
              ),
              child: Center(
                child: isDone
                    ? const Icon(
                        Icons.local_fire_department,
                        color: Colors.white,
                        size: 20,
                      )
                    : Text(
                        s.$2,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),
          ],
        );
      }).toList(),
    );
  }
}

// 3. PEMBELIAN TERAKHIR
class PembelianTerakhirSection extends StatelessWidget {
  const PembelianTerakhirSection({super.key});

  @override
  Widget build(BuildContext context) {
    const items = [
      (
        'Nasi Ayam Bakar',
        'https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?w=400',
      ),
      (
        'Nasi Goreng',
        'https://images.unsplash.com/photo-1512058564366-18510be2db19?w=400',
      ),
      (
        'Nasi Rames',
        'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=400',
      ),
      (
        'Ayam Penyet',
        'https://images.unsplash.com/photo-1562967914-608f82629710?w=400',
      ),
    ];
    return Column(
      children: [
        const _SectionHeader(judul: 'Pembelian Terakhir'),
        const SizedBox(height: 12),
        SizedBox(
          height: 112,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (context, i) => GestureDetector(
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Pesan ulang ${items[i].$1}...')),
              ),
              child: Container(
                width: 82,
                clipBehavior: Clip.antiAlias,
                decoration: _cardDecor(16),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      items[i].$2,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          const Icon(Icons.fastfood, color: AppColors.primary),
                    ),
                    _badgeHarga('Rp10.000', fontSize: 10),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// 4. BANNER ASISTEN JIRA
class BannerJiraCard extends StatefulWidget {
  const BannerJiraCard({super.key});
  @override
  State<BannerJiraCard> createState() => _BannerJiraCardState();
}

class _BannerJiraCardState extends State<BannerJiraCard> {
  final _ctrl = TextEditingController();
  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => bukaChatJira(context),
      child: Container(
        height: 145,
        padding: const EdgeInsets.fromLTRB(18, 16, 14, 14),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Sekarang pesananmu bisa dibantu oleh Jira!',
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    height: 36,
                    padding: const EdgeInsets.only(left: 14, right: 6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _ctrl,
                            onSubmitted: (v) {
                              bukaChatJira(context, v);
                              _ctrl.clear();
                            },
                            style: const TextStyle(fontSize: 12),
                            decoration: const InputDecoration(
                              hintText: 'Ketik Disini',
                              filled: false,
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        ),
                        const CircleAvatar(
                          radius: 13,
                          backgroundColor: AppColors.accentPeach,
                          child: Icon(
                            Icons.mic_none,
                            color: AppColors.primary,
                            size: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 2,
              child: Image.asset(
                'assets/images/maskot_rasa.png',
                height: 88,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.pets,
                  size: 60,
                  color: AppColors.secondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 5. GRID REKOMENDASI DENGAN FILTER PENCARIAN
class RekomendasiGridSection extends StatefulWidget {
  final String kataKunci;
  const RekomendasiGridSection({super.key, this.kataKunci = ''});

  @override
  State<RekomendasiGridSection> createState() => _RekomendasiGridSectionState();
}

class _RekomendasiGridSectionState extends State<RekomendasiGridSection> {
  final List _menu = [
    {
      'nama': 'Mie Goreng Spesial',
      'kantin': 'Kantin Bu Siti',
      'harga': 'Rp10.000',
      'isFav': false,
      'img':
          'https://images.unsplash.com/photo-1585032226651-759b368d7246?w=500',
    },
    {
      'nama': 'Es Jeruk Peras',
      'kantin': 'Kedai Jus Kampus',
      'harga': 'Rp10.000',
      'isFav': false,
      'img':
          'https://images.unsplash.com/photo-1613478223719-2ab802602423?w=500',
    },
    {
      'nama': 'Nasi Ayam Geprek',
      'kantin': 'Warung Pak Budi',
      'harga': 'Rp10.000',
      'isFav': false,
      'img':
          'https://images.unsplash.com/photo-1604908176997-125f25cc6f3d?w=500',
    },
    {
      'nama': 'Paket Ayam Kremes',
      'kantin': 'Dapur Nusantara',
      'harga': 'Rp10.000',
      'isFav': false,
      'img': 'https://images.unsplash.com/photo-1562967914-608f82629710?w=500',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final hasilFilter = _menu
        .where(
          (item) => item['nama'].toString().toLowerCase().contains(
            widget.kataKunci.toLowerCase(),
          ),
        )
        .toList();

    return Column(
      children: [
        const _SectionHeader(judul: 'Rekomendasi'),
        const SizedBox(height: 12),
        if (hasilFilter.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: Text(
              'Menu tidak ditemukan',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: hasilFilter.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 1.05,
            ),
            itemBuilder: (context, i) {
              final item = hasilFilter[i];
              final isFav = item['isFav'] as bool;
              return GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailMenuScreen(
                      nama: item['nama'] as String,
                      harga: item['harga'] as String,
                      img: item['img'] as String,
                      kantin: item['kantin'] as String,
                    ),
                  ),
                ),
                child: Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: _cardDecor(18),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        item['img'] as String,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const Icon(
                          Icons.restaurant,
                          size: 40,
                          color: AppColors.primary,
                        ),
                      ),
                      Positioned(
                        top: 8,
                        left: 8,
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Row(
                                children: [
                                  Text(
                                    '5.0',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(width: 2),
                                  Icon(
                                    Icons.star,
                                    color: AppColors.secondary,
                                    size: 13,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 6),
                            GestureDetector(
                              onTap: () =>
                                  setState(() => item['isFav'] = !isFav),
                              child: CircleAvatar(
                                radius: 11,
                                backgroundColor: Colors.white,
                                child: Icon(
                                  isFav
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  size: 13,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        left: 8,
                        bottom: 32,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black54,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            item['nama'] as String,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      _badgeHarga(item['harga'] as String, fontSize: 12),
                    ],
                  ),
                ),
              );
            },
          ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String judul;
  const _SectionHeader({required this.judul});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          judul,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const Row(
          children: [
            Text(
              'Lihat Semua',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
            SizedBox(width: 4),
            Icon(
              Icons.arrow_circle_right_outlined,
              size: 15,
              color: AppColors.primary,
            ),
          ],
        ),
      ],
    );
  }
}
