import 'package:flutter/material.dart';

import '../models/kantin.dart';
import '../models/menu_kantin.dart';
import '../widgets/kantin_card.dart'; // untuk KantinColors
import '../widgets/menu_card.dart';
import 'detail_menu_page.dart';

class _TabKategori {
  final String label;
  final IconData icon;
  final KategoriMenuKantin kategori;

  const _TabKategori(this.label, this.icon, this.kategori);
}

const _daftarTab = [
  _TabKategori('Utama', Icons.restaurant, KategoriMenuKantin.utama),
  _TabKategori('Camilan', Icons.cookie_outlined, KategoriMenuKantin.camilan),
  _TabKategori('Penutup', Icons.cake_outlined, KategoriMenuKantin.penutup),
  _TabKategori(
      'Minuman', Icons.local_drink_outlined, KategoriMenuKantin.minuman),
];

class MenuKantinPage extends StatefulWidget {
  final Kantin kantin;

  const MenuKantinPage({super.key, required this.kantin});

  @override
  State<MenuKantinPage> createState() => _MenuKantinPageState();
}

class _MenuKantinPageState extends State<MenuKantinPage> {
  static const _cokelat = KantinColors.cokelat;

  // lebar maksimal isi halaman di layar lebar
  static const double _lebarKonten = 1100;

  // jarak antar tab (mengikuti Figma)
  static const double _jarakTab = 11;

  KategoriMenuKantin _tabAktif = KategoriMenuKantin.utama;
  final Set<String> _favorit = {}; // id menu yang di-love

  // menu milik kantin ini, sesuai tab yang dipilih
  List<MenuKantin> get _hasil {
    return daftarMenuDummy
        .where((m) => m.kantinId == widget.kantin.id && m.kategori == _tabAktif)
        .toList();
  }

  /// Jarak kiri-kanan: 35 di HP, makin besar di layar lebar.
  double _sisi(double lebar) {
    if (lebar <= _lebarKonten + 70) return 35;
    return (lebar - _lebarKonten) / 2;
  }

  void _setFavorit(String id, bool value) {
    setState(() {
      if (value) {
        _favorit.add(id);
      } else {
        _favorit.remove(id);
      }
    });
  }

  void _toggleFavorit(String id) {
    _setFavorit(id, !_favorit.contains(id));
  }

  void _bukaDetail(MenuKantin menu) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailMenuPage(
          menu: menu,
          isFavorit: _favorit.contains(menu.id),
          onFavoritChanged: (value) => _setFavorit(menu.id, value),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final data = _hasil;

    return Scaffold(
      backgroundColor: KantinColors.kuning,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final lebar = constraints.maxWidth;
          final sisi = _sisi(lebar);
          final layarLebar = lebar > 560;

          return Column(
            children: [
              _buildHeader(context, sisi),
              Expanded(
                // pita oranye berisi tab, panel menu menyambung di bawahnya
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: KantinColors.oranye,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(40)),
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(30, 10, 30, 0),
                        child: Center(
                          // keempat tab berkumpul di tengah dengan jarak tetap,
                          // dan mengecil otomatis kalau layar sangat sempit
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                for (var i = 0; i < _daftarTab.length; i++) ...[
                                  if (i > 0) const SizedBox(width: _jarakTab),
                                  _buildTab(_daftarTab[i]),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: KantinColors.latar,
                            // di layar lebar tab ada di tengah, jadi
                            // kedua sudut atas dibuat melengkung
                            borderRadius: layarLebar
                                ? const BorderRadius.vertical(
                                    top: Radius.circular(40))
                                : const BorderRadius.only(
                                    topRight: Radius.circular(40)),
                          ),
                          child: data.isEmpty
                              ? const Center(child: Text('Belum ada menu'))
                              : GridView.builder(
                                  padding:
                                      EdgeInsets.fromLTRB(sisi, 22, sisi, 68),
                                  itemCount: data.length,
                                  // 1 kolom di HP, otomatis 2 kolom di layar lebar
                                  // tinggi 184 = 137 foto + 14 + 1 garis + 32 jarak
                                  gridDelegate:
                                      const SliverGridDelegateWithMaxCrossAxisExtent(
                                    maxCrossAxisExtent: 520,
                                    mainAxisExtent: 184,
                                    crossAxisSpacing: 32,
                                    mainAxisSpacing: 0,
                                  ),
                                  itemBuilder: (context, i) {
                                    final menu = data[i];
                                    return MenuCard(
                                      menu: menu,
                                      isFavorit: _favorit.contains(menu.id),
                                      onFavorit: () => _toggleFavorit(menu.id),
                                      onTap: () => _bukaDetail(menu),
                                    );
                                  },
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context, double sisi) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(sisi, 40, sisi, 52),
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
            Expanded(
              child: Text(
                widget.kantin.nama,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(width: 26), // penyeimbang supaya judul tetap di tengah
          ],
        ),
      ),
    );
  }

  Widget _buildTab(_TabKategori tab) {
    final aktif = tab.kategori == _tabAktif;

    return GestureDetector(
      onTap: () => setState(() => _tabAktif = tab.kategori),
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 74,
        height: 91,
        padding: const EdgeInsets.only(top: 10),
        decoration: BoxDecoration(
          // tab aktif warnanya sama dengan panel, jadi terlihat menyatu
          color: aktif ? KantinColors.latar : Colors.transparent,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 52,
              height: 62,
              decoration: BoxDecoration(
                color: aktif ? KantinColors.kuning : KantinColors.peach,
                borderRadius: BorderRadius.circular(26),
              ),
              child: Icon(tab.icon, size: 30, color: KantinColors.oranye),
            ),
            const SizedBox(height: 4),
            Text(
              tab.label,
              style: const TextStyle(
                fontSize: 10,
                color: _cokelat,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}