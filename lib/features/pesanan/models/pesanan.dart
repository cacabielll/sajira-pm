import 'dart:math';

import 'package:flutter/foundation.dart';

import '../../kantin/models/menu_kantin.dart';
import 'keranjang.dart';

enum StatusPesanan {
  menungguKonfirmasi,
  sedangDisiapkan,
  siapDiambil,
  selesai,
  dibatalkan,
}

extension StatusPesananLabel on StatusPesanan {
  String get label {
    switch (this) {
      case StatusPesanan.menungguKonfirmasi:
        return 'Menunggu Konfirmasi';
      case StatusPesanan.sedangDisiapkan:
        return 'Sedang Disiapkan';
      case StatusPesanan.siapDiambil:
        return 'Siap Diambil';
      case StatusPesanan.selesai:
        return 'Selesai';
      case StatusPesanan.dibatalkan:
        return 'Dibatalkan';
    }
  }
}

/// 29 Nov, 01:20 pm
String formatTanggalWaktu(DateTime d) {
  const bulan = [
    'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
    'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des',
  ];
  final jam12 = d.hour % 12 == 0 ? 12 : d.hour % 12;
  final jam = jam12.toString().padLeft(2, '0');
  final menit = d.minute.toString().padLeft(2, '0');
  final ampm = d.hour >= 12 ? 'pm' : 'am';
  return '${d.day} ${bulan[d.month - 1]}, $jam:$menit $ampm';
}

/// Salinan satu baris keranjang saat pesanan dibuat.
/// Dibuat terpisah supaya riwayat tidak ikut berubah kalau keranjang diubah.
class ItemPesanan {
  final MenuKantin menu;
  final int jumlah;

  const ItemPesanan({required this.menu, required this.jumlah});

  int get totalHarga => menu.harga * jumlah;
}

class Pesanan {
  final String id; // nomor order, contoh: 0881990
  final String kodePengambilan; // contoh: SJ-4821
  final List<ItemPesanan> items;
  final DateTime waktuPesan;
  final String waktuAmbil; // contoh: 12.45
  final String catatan;
  final String metodeBayar;
  final int subtotal;
  final int pajak;
  final int total;
  StatusPesanan status;
  String? alasanBatal;

  Pesanan({
    required this.id,
    required this.kodePengambilan,
    required this.items,
    required this.waktuPesan,
    required this.waktuAmbil,
    required this.catatan,
    required this.metodeBayar,
    required this.subtotal,
    required this.pajak,
    required this.total,
    this.status = StatusPesanan.menungguKonfirmasi,
    this.alasanBatal,
  });

  bool get selesai => status == StatusPesanan.selesai;
  bool get dibatalkan => status == StatusPesanan.dibatalkan;
  bool get aktif => !selesai && !dibatalkan;

  /// Total porsi di pesanan ini.
  int get jumlahItem => items.fold(0, (sum, e) => sum + e.jumlah);

  /// "Nasi Goreng" atau "Nasi Goreng +2 lainnya".
  String get namaRingkas {
    final nama = items.first.menu.nama;
    if (items.length == 1) return nama;
    return '$nama +${items.length - 1} lainnya';
  }
}

/// Semua pesanan, dipakai seluruh aplikasi.
/// Halaman yang memakainya cukup dibungkus ListenableBuilder.
class RiwayatPesanan extends ChangeNotifier {
  RiwayatPesanan._();
  static final RiwayatPesanan instance = RiwayatPesanan._();

  final _acak = Random();
  final List<Pesanan> _daftar = []; // terbaru di urutan pertama

  List<Pesanan> get daftar => List.unmodifiable(_daftar);

  /// Belum selesai dan tidak dibatalkan (tab Aktif).
  List<Pesanan> get daftarAktif => _daftar.where((p) => p.aktif).toList();

  /// Sudah selesai (tab Selesai).
  List<Pesanan> get daftarSelesai =>
      _daftar.where((p) => p.selesai).toList();

  /// Dibatalkan (tab Dibatalkan).
  List<Pesanan> get daftarBatal =>
      _daftar.where((p) => p.dibatalkan).toList();

  Pesanan? cari(String id) {
    for (final p in _daftar) {
      if (p.id == id) return p;
    }
    return null;
  }

  String _buatId() {
    String id;
    do {
      id = _acak.nextInt(10000000).toString().padLeft(7, '0');
    } while (cari(id) != null);
    return id;
  }

  String _buatKode() {
    return 'SJ-${(1000 + _acak.nextInt(9000))}';
  }

  /// Ubah isi keranjang menjadi pesanan baru, lalu kosongkan keranjang.
  Pesanan buatDariKeranjang({
    required String waktuAmbil,
    String catatan = '',
    String metodeBayar = 'QRIS',
  }) {
    final keranjang = Keranjang.instance;
    if (keranjang.kosong) {
      throw StateError('Keranjang masih kosong');
    }

    final pesanan = Pesanan(
      id: _buatId(),
      kodePengambilan: _buatKode(),
      items: keranjang.items
          .map((e) => ItemPesanan(menu: e.menu, jumlah: e.jumlah))
          .toList(),
      waktuPesan: DateTime.now(),
      waktuAmbil: waktuAmbil,
      catatan: catatan,
      metodeBayar: metodeBayar,
      subtotal: keranjang.subtotal,
      pajak: keranjang.pajak,
      total: keranjang.total,
    );

    _daftar.insert(0, pesanan);
    keranjang.kosongkan();
    notifyListeners();
    return pesanan;
  }

  /// Pindah ke status berikutnya. Berhenti di "Selesai".
  /// Sementara dipakai untuk simulasi, nanti diganti data dari penjual/server.
  void majukanStatus(String id) {
    final pesanan = cari(id);
    if (pesanan == null || !pesanan.aktif) return;

    pesanan.status = StatusPesanan.values[pesanan.status.index + 1];
    notifyListeners();
  }

  /// Batalkan pesanan yang masih aktif.
  void batalkan(String id, String alasan) {
    final pesanan = cari(id);
    if (pesanan == null || !pesanan.aktif) return;

    pesanan.status = StatusPesanan.dibatalkan;
    pesanan.alasanBatal = alasan;
    notifyListeners();
  }
}