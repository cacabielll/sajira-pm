import 'package:flutter/material.dart';

import '../../pesanan/models/keranjang.dart';
import '../../pesanan/pages/konfirmasi_pesanan_page.dart';
import '../models/menu_kantin.dart';
import '../widgets/kantin_card.dart'; // untuk KantinColors

class DetailMenuPage extends StatefulWidget {
  final MenuKantin menu;
  final bool isFavorit;
  final ValueChanged<bool>? onFavoritChanged;

  const DetailMenuPage({
    super.key,
    required this.menu,
    this.isFavorit = false,
    this.onFavoritChanged,
  });

  @override
  State<DetailMenuPage> createState() => _DetailMenuPageState();
}

class _DetailMenuPageState extends State<DetailMenuPage> {
  late bool _favorit = widget.isFavorit;

  // menu lain dari kantin yang sama sebagai rekomendasi
  List<MenuKantin> get _rekomendasi {
    return daftarMenuDummy
        .where((m) =>
            m.kantinId == widget.menu.kantinId && m.id != widget.menu.id)
        .take(8)
        .toList();
  }

  void _masukKeranjang() {
    Keranjang.instance.tambah(widget.menu);

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${widget.menu.nama} ditambahkan ke keranjang'),
          backgroundColor: KantinColors.oranye,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  void _pesanSekarang() {
    Keranjang.instance.tambah(widget.menu);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const KonfirmasiPesananPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final menu = widget.menu;

    return Scaffold(
      backgroundColor: KantinColors.kuning,
      body: Column(
        children: [
          _buildHeader(context, menu),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: KantinColors.latar,
                borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(top: 35, bottom: 100),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 35),
                      child: _buildIsi(menu),
                    ),
                    const SizedBox(height: 28),
                    _buildRekomendasi(context),
                    const SizedBox(height: 28),
                    _buildTombol(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, MenuKantin menu) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(35, 40, 35, 28),
        child: Row(
          children: [
            GestureDetector(
              onTap: () => Navigator.maybePop(context),
              child: Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: KantinColors.oranye, width: 2),
                ),
                child: const Icon(Icons.chevron_left,
                    size: 18, color: KantinColors.oranye),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    menu.nama,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                    decoration: BoxDecoration(
                      color: KantinColors.oranye,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          menu.rating.toStringAsFixed(1),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 2),
                        const Icon(Icons.star,
                            size: 11, color: KantinColors.kuning),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {
                setState(() => _favorit = !_favorit);
                widget.onFavoritChanged?.call(_favorit);
              },
              child: Container(
                width: 24,
                height: 24,
                decoration: const BoxDecoration(
                  color: KantinColors.oranye,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _favorit ? Icons.favorite : Icons.favorite_border,
                  size: 14,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIsi(MenuKantin menu) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: SizedBox(
            height: 224,
            width: double.infinity,
            child: Image.asset(
              menu.gambar,
              fit: BoxFit.cover,
              // placeholder kalau foto belum ada
              errorBuilder: (_, _, _) => Container(
                color: Colors.black12,
                child: const Icon(Icons.restaurant,
                    color: Colors.black38, size: 48),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            menu.hargaRupiah,
            style: const TextStyle(
              color: KantinColors.oranye,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Divider(
          height: 1,
          thickness: 1,
          color: KantinColors.oranye.withValues(alpha: 0.2),
        ),
        const SizedBox(height: 14),
        Text(
          menu.deskripsi,
          style: const TextStyle(
            color: KantinColors.cokelat,
            fontSize: 11,
            height: 1.25,
          ),
        ),
      ],
    );
  }

  Widget _buildRekomendasi(BuildContext context) {
    final data = _rekomendasi;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 35),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Rekomendasi Menu',
                style: TextStyle(
                  color: KantinColors.cokelat,
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                ),
              ),
              GestureDetector(
                onTap: () {
                  // TODO: lihat semua rekomendasi
                },
                child: Row(
                  children: [
                    const Text(
                      'Lihat Semua',
                      style: TextStyle(
                        color: KantinColors.oranye,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border:
                            Border.all(color: KantinColors.oranye, width: 1.5),
                      ),
                      child: const Icon(Icons.chevron_right,
                          size: 13, color: KantinColors.oranye),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 113,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 35),
            itemCount: data.length,
            separatorBuilder: (_, _) => const SizedBox(width: 9),
            itemBuilder: (context, i) {
              final m = data[i];
              return GestureDetector(
                onTap: () {
                  // buka detail menu rekomendasi
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailMenuPage(menu: m),
                    ),
                  );
                },
                child: _buildKartuRekomendasi(m),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildKartuRekomendasi(MenuKantin m) {
    return SizedBox(
      width: 76,
      height: 113,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              m.gambar,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                color: Colors.black12,
                child: const Icon(Icons.restaurant,
                    color: Colors.black38, size: 24),
              ),
            ),
            Positioned(
              left: 4,
              bottom: 5,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                decoration: BoxDecoration(
                  color: KantinColors.oranye,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  m.hargaRupiah,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTombol() {
    return Center(
      child: Column(
        children: [
          SizedBox(
            width: 222,
            height: 44,
            child: ElevatedButton(
              onPressed: _pesanSekarang,
              style: ElevatedButton.styleFrom(
                backgroundColor: KantinColors.oranye,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: const StadiumBorder(),
                padding: EdgeInsets.zero,
              ),
              child: const Text(
                'Pesan Sekarang',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: 226,
            height: 44,
            child: ElevatedButton(
              onPressed: _masukKeranjang,
              style: ElevatedButton.styleFrom(
                backgroundColor: KantinColors.peach,
                foregroundColor: KantinColors.oranye,
                elevation: 0,
                shape: const StadiumBorder(),
                padding: EdgeInsets.zero,
              ),
              child: const Text(
                'Masukan Keranjang',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
            ),
          ),
        ],
      ),
    );
  }
}