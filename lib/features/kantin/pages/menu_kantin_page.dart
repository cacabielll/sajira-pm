import 'package:flutter/material.dart';

import '../models/kantin.dart';
import '../models/menu_kantin.dart';
import '../widgets/kantin_card.dart'; // untuk KantinColors
import '../widgets/menu_card.dart';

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
  static const _cokelat = Color(0xFF4A1E10);

  KategoriMenuKantin _tabAktif = KategoriMenuKantin.utama;
  final Set<String> _favorit = {}; // id menu yang di-love

  // menu milik kantin ini, sesuai tab yang dipilih
  List<MenuKantin> get _hasil {
    return daftarMenuDummy
        .where((m) => m.kantinId == widget.kantin.id && m.kategori == _tabAktif)
        .toList();
  }

  void _toggleFavorit(String id) {
    setState(() {
      if (_favorit.contains(id)) {
        _favorit.remove(id);
      } else {
        _favorit.add(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final data = _hasil;

    return Scaffold(
      backgroundColor: KantinColors.kuning,
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(
            // pita oranye berisi tab, panel menu menyambung di bawahnya
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: KantinColors.oranye,
                borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(30, 10, 30, 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        for (final tab in _daftarTab) _buildTab(tab),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        color: KantinColors.latar,
                        borderRadius:
                            BorderRadius.only(topRight: Radius.circular(40)),
                      ),
                      child: data.isEmpty
                          ? const Center(child: Text('Belum ada menu'))
                          : ListView.builder(
                              padding:
                                  const EdgeInsets.fromLTRB(35, 22, 35, 68),
                              itemCount: data.length,
                              itemBuilder: (context, i) {
                                final menu = data[i];
                                return MenuCard(
                                  menu: menu,
                                  isFavorit: _favorit.contains(menu.id),
                                  onFavorit: () => _toggleFavorit(menu.id),
                                  onTap: () {
                                    // TODO: ke halaman detail menu
                                  },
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
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(35, 40, 35, 52),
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
                color: aktif ? KantinColors.kuning : const Color(0xFFFBEFD0),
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