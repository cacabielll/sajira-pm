import 'package:flutter/material.dart';
import 'package:sajira/theme/app_theme.dart';

import '../../pesanan/models/keranjang.dart';
import '../../pesanan/pages/keranjang_page.dart';
import '../models/kantin.dart';
import '../widgets/kantin_card.dart';
import 'menu_kantin_page.dart';

class KantinListPage extends StatefulWidget {
  const KantinListPage({super.key});

  @override
  State<KantinListPage> createState() => _KantinListPageState();
}

class _KantinListPageState extends State<KantinListPage> {
  final _searchC = TextEditingController();
  String _query = '';
  KategoriMenu? _filter; // null = semua kategori

  // kantin yang cocok dengan search DAN filter kategori
  List<Kantin> get _hasil {
    return daftarKantinDummy.where((k) {
      final cocokNama = k.nama.toLowerCase().contains(_query.toLowerCase());
      final cocokKategori = _filter == null || k.kategori.contains(_filter);
      return cocokNama && cocokKategori;
    }).toList();
  }

  @override
  void dispose() {
    _searchC.dispose();
    super.dispose();
  }

  void _bukaFilter() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Filter Kategori',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                children: [
                  _chip(ctx, 'Semua', null),
                  _chip(ctx, 'Makanan', KategoriMenu.makanan),
                  _chip(ctx, 'Minuman', KategoriMenu.minuman),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _chip(BuildContext ctx, String label, KategoriMenu? value) {
    final aktif = _filter == value;
    return ChoiceChip(
      label: Text(label),
      selected: aktif,
      selectedColor: KantinColors.oranye,
      labelStyle: TextStyle(
        color: aktif ? Colors.white : AppColors.textPrimary,
      ),
      onSelected: (_) {
        setState(() => _filter = value);
        Navigator.pop(ctx);
      },
    );
  }

  void _bukaMenu(Kantin kantin) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => MenuKantinPage(kantin: kantin)),
    );
  }

  void _bukaKeranjang() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const KeranjangPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final data = _hasil;

    return Scaffold(
      backgroundColor: KantinColors.kuning,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: KantinColors.latar,
                borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
              ),
              child: data.isEmpty
                  ? const Center(child: Text('Kantin tidak ditemukan'))
                  : ListView.separated(
                      // padding bawah besar supaya tidak ketutup bottom nav
                      padding: const EdgeInsets.fromLTRB(35, 30, 35, 100),
                      itemCount: data.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 12),
                      itemBuilder: (context, i) {
                        return KantinCard(
                          kantin: data[i],
                          onTap: () => _bukaMenu(data[i]),
                        );
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(35, 12, 35, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: _buildSearchBar()),
                const SizedBox(width: 14),
                _buildTombolKeranjang(),
                const SizedBox(width: 6),
                _iconBtn(Icons.favorite_border, () {
                  // TODO: ke halaman favorit
                }),
                const SizedBox(width: 6),
                _iconBtn(Icons.notifications_none, () {
                  // TODO: ke halaman notifikasi
                }),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Kantin',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.w800,
              ),
            ),
            const Text(
              'Mau Makan Di Kantin Mana Hari Ini?',
              style: TextStyle(
                color: KantinColors.oranye,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      height: 28,
      padding: const EdgeInsets.only(left: 12, right: 3),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _searchC,
              onChanged: (value) => setState(() => _query = value),
              style: const TextStyle(fontSize: 11),
              // filled/border dimatikan supaya tidak ikut inputDecorationTheme
              decoration: const InputDecoration(
                hintText: 'Search',
                hintStyle:
                    TextStyle(fontSize: 11, color: AppColors.textSecondary),
                filled: false,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                isCollapsed: true,
              ),
            ),
          ),
          GestureDetector(
            onTap: _bukaFilter,
            child: Container(
              width: 22,
              height: 22,
              decoration: const BoxDecoration(
                color: KantinColors.oranye,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.tune, size: 13, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  /// Ikon keranjang + badge jumlah porsi (otomatis update).
  Widget _buildTombolKeranjang() {
    return ListenableBuilder(
      listenable: Keranjang.instance,
      builder: (context, _) {
        final jumlah = Keranjang.instance.jumlahItem;

        return Stack(
          clipBehavior: Clip.none,
          children: [
            _iconBtn(Icons.shopping_cart_outlined, _bukaKeranjang),
            if (jumlah > 0)
              Positioned(
                top: -4,
                right: -4,
                child: IgnorePointer(
                  child: Container(
                    constraints:
                        const BoxConstraints(minWidth: 14, minHeight: 14),
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: KantinColors.oranye,
                      borderRadius: BorderRadius.circular(7),
                      border: Border.all(color: KantinColors.kuning, width: 1),
                    ),
                    child: Text(
                      jumlah > 99 ? '99+' : '$jumlah',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 8,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _iconBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: KantinColors.peach,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 17, color: KantinColors.oranye),
      ),
    );
  }
}