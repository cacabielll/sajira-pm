import 'package:flutter/foundation.dart';

import '../../kantin/models/menu_kantin.dart';

/// 18000 -> "Rp18.000"
String formatRupiah(int nilai) {
  final s = nilai.toString();
  final buf = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
    buf.write(s[i]);
  }
  return 'Rp$buf';
}

class ItemKeranjang {
  final MenuKantin menu;
  int jumlah;

  ItemKeranjang({required this.menu, this.jumlah = 1});

  int get totalHarga => menu.harga * jumlah;
}

/// Keranjang tunggal yang dipakai seluruh aplikasi.
/// Halaman yang memakainya cukup dibungkus ListenableBuilder.
class Keranjang extends ChangeNotifier {
  Keranjang._();
  static final Keranjang instance = Keranjang._();

  static const int persenPajak = 10;

  final List<ItemKeranjang> _items = [];

  List<ItemKeranjang> get items => List.unmodifiable(_items);
  bool get kosong => _items.isEmpty;

  /// Total jumlah porsi (bukan jumlah jenis menu).
  int get jumlahItem => _items.fold(0, (sum, e) => sum + e.jumlah);

  int get subtotal => _items.fold(0, (sum, e) => sum + e.totalHarga);
  int get pajak => subtotal * persenPajak ~/ 100;
  int get total => subtotal + pajak;

  /// Tambah menu. Kalau sudah ada di keranjang, jumlahnya bertambah.
  void tambah(MenuKantin menu) {
    final index = _items.indexWhere((e) => e.menu.id == menu.id);
    if (index >= 0) {
      _items[index].jumlah++;
    } else {
      _items.add(ItemKeranjang(menu: menu));
    }
    notifyListeners();
  }

  /// Kurangi jumlah, minimal 1. Untuk menghapus pakai [hapus].
  void kurang(String menuId) {
    final index = _items.indexWhere((e) => e.menu.id == menuId);
    if (index >= 0 && _items[index].jumlah > 1) {
      _items[index].jumlah--;
      notifyListeners();
    }
  }

  /// Dipakai tombol "Batalkan".
  void hapus(String menuId) {
    _items.removeWhere((e) => e.menu.id == menuId);
    notifyListeners();
  }

  void kosongkan() {
    _items.clear();
    notifyListeners();
  }
}