enum KategoriMenuKantin { utama, camilan, penutup, minuman }

class MenuKantin {
  final String id;
  final String kantinId; // cocok dengan Kantin.id
  final String nama;
  final String deskripsi;
  final int harga;
  final double rating;
  final String gambar;
  final KategoriMenuKantin kategori;

  const MenuKantin({
    required this.id,
    required this.kantinId,
    required this.nama,
    required this.deskripsi,
    required this.harga,
    required this.rating,
    required this.gambar,
    required this.kategori,
  });

  /// 18000 -> "Rp18.000"
  String get hargaRupiah {
    final s = harga.toString();
    final buf = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
      buf.write(s[i]);
    }
    return 'Rp$buf';
  }
}

const _utama = KategoriMenuKantin.utama;
const _camilan = KategoriMenuKantin.camilan;
const _penutup = KategoriMenuKantin.penutup;
const _minuman = KategoriMenuKantin.minuman;

/// Membuat satu menu.
/// - id     : `kantin_kode`
/// - gambar : `assets/images/menu_kode.jpg`
///   (kode sama = foto sama, jadi "Es Teh" di semua kantin cukup 1 foto)
MenuKantin _m(
  String kantin,
  String kode,
  String nama,
  int harga,
  KategoriMenuKantin kategori, {
  String? deskripsi,
}) {
  return MenuKantin(
    id: '${kantin}_$kode',
    kantinId: kantin,
    nama: nama,
    deskripsi: deskripsi ?? 'Pesan $nama favoritmu di kantin kampus.',
    harga: harga,
    rating: 4.5, // PLACEHOLDER
    gambar: 'assets/images/menu_$kode.jpg',
    kategori: kategori,
  );
}

const _ketGorenganLoman =
    'Pilihan: mendoan, piscok, bakwan, tahu berontak, sosis solo, risol.';
const _ketGorenganJukut = 'Pilihan: tempura, dumpling, dan sosis.';
const _ketGorenganLotek = 'Pilihan: mendoan, bakwan, tahu berontak.';
const _ketKopi = 'Pilihan: Good Day, Nescafe, Caffino, Tora Bika, Fresco.';
const _ketCireng = 'Pilihan isi: ayam, keju, hati, jando.';

/// Semua kantin menjual menu penutup yang sama.
const _semuaKantin = [
  'loman',
  'mie_academy',
  'ayam_jukut',
  'ayam_geprek',
  'ayam_katsu',
  'lotek',
];

/// Menu penutup untuk satu kantin (harga 5-7 ribu).
List<MenuKantin> _menuPenutup(String kantin) {
  return [
    _m(kantin, 'brownis_lumer', 'Brownis Lumer', 7000, _penutup),
    _m(kantin, 'pisang_cokelat', 'Pisang Cokelat', 5000, _penutup),
    _m(kantin, 'donat_meses', 'Donat Meses', 5000, _penutup),
    _m(kantin, 'bubur_sumsum', 'Bubur Sumsum', 6000, _penutup),
    _m(kantin, 'martabak_mini', 'Martabak Mini Manis', 7000, _penutup),
    _m(kantin, 'salad_buah', 'Salad Buah', 6000, _penutup),
  ];
}

// HARGA di bawah ini PERKIRAAN (placeholder), WAJIB diganti dengan harga asli.
// Rating juga placeholder.
final List<MenuKantin> daftarMenuDummy = [
  // ===== 1. Kantin Khas Loman =====
  _m('loman', 'bakso_ayam', 'Bakso Ayam', 12000, _utama),
  _m('loman', 'soto', 'Soto', 12000, _utama),
  _m('loman', 'nasi_goreng', 'Nasi Goreng', 15000, _utama),
  _m('loman', 'nasi_rames', 'Nasi Rames', 12000, _utama),
  _m('loman', 'mie_instan', 'Aneka Mie Instan', 8000, _utama),
  _m('loman', 'gorengan', 'Gorengan', 2000, _camilan, deskripsi: _ketGorenganLoman),
  _m('loman', 'es_teh', 'Es Teh', 3000, _minuman),
  _m('loman', 'air_mineral', 'Air Mineral', 3000, _minuman),
  _m('loman', 'nutrisari', 'Nutrisari', 4000, _minuman),
  _m('loman', 'kopi_kemasan', 'Kopi Kemasan', 5000, _minuman, deskripsi: _ketKopi),
  _m('loman', 'max_tea_tarik', 'Max Tea Tarik', 5000, _minuman),
  _m('loman', 'milo', 'Milo', 6000, _minuman),

  // ===== 2. Kantin Mie Academy =====
  _m('mie_academy', 'baso_cuanki_bandung', 'Baso Cuanki Bandung', 13000, _utama),
  _m('mie_academy', 'bakso_sapi', 'Bakso Sapi', 14000, _utama),
  _m('mie_academy', 'mie_chili_oil', 'Mie Chili Oil', 15000, _utama),
  _m('mie_academy', 'nasi_chicken_karaage', 'Nasi Chicken Karaage', 18000, _utama),
  _m('mie_academy', 'siomay', 'Siomay', 10000, _utama),
  _m('mie_academy', 'pangsit', 'Pangsit Goreng/Kuah', 10000, _utama),
  _m('mie_academy', 'mie_instan', 'Aneka Mie Instan', 8000, _utama),
  _m('mie_academy', 'pentol_ayam', 'Pentol Ayam', 5000, _camilan),
  _m('mie_academy', 'basreng', 'Basreng', 5000, _camilan),
  _m('mie_academy', 'sempol_ayam', 'Sempol Ayam', 5000, _camilan),
  _m('mie_academy', 'cireng', 'Cireng', 5000, _camilan, deskripsi: _ketCireng),
  _m('mie_academy', 'es_teh', 'Es Teh', 3000, _minuman),
  _m('mie_academy', 'air_mineral', 'Air Mineral', 3000, _minuman),
  _m('mie_academy', 'nutrisari', 'Nutrisari', 4000, _minuman),
  _m('mie_academy', 'kopi_kemasan', 'Kopi Kemasan', 5000, _minuman, deskripsi: _ketKopi),
  _m('mie_academy', 'max_tea_tarik', 'Max Tea Tarik', 5000, _minuman),
  _m('mie_academy', 'milo', 'Milo', 6000, _minuman),
  _m('mie_academy', 'kitkat', 'KitKat', 7000, _minuman),
  _m('mie_academy', 'drink_beng_beng', 'Drink Beng Beng', 7000, _minuman),
  _m('mie_academy', 'chocolatos_matcha', 'Chocolatos Matcha', 7000, _minuman),
  _m('mie_academy', 'chocolatos_coklat', 'Chocolatos Coklat', 7000, _minuman),
  _m('mie_academy', 'cadbury', 'Cadbury', 7000, _minuman),

  // ===== 3. Kantin Ayam Jukut =====
  _m('ayam_jukut', 'nasi_ayam_jukut', 'Nasi Ayam Jukut', 15000, _utama),
  _m('ayam_jukut', 'baso_aci', 'Baso Aci', 10000, _utama),
  _m('ayam_jukut', 'nasi_rames', 'Nasi Rames', 12000, _utama),
  _m('ayam_jukut', 'seblak', 'Seblak', 12000, _utama),
  _m('ayam_jukut', 'jukut_goreng', 'Jukut Goreng', 5000, _camilan),
  _m('ayam_jukut', 'usus_crispy', 'Usus Crispy', 5000, _camilan),
  _m('ayam_jukut', 'jamur_crispy', 'Jamur Crispy', 7000, _camilan),
  _m('ayam_jukut', 'gorengan', 'Gorengan', 2000, _camilan, deskripsi: _ketGorenganJukut),
  _m('ayam_jukut', 'tela_tela', 'Tela Tela', 7000, _camilan),
  _m('ayam_jukut', 'es_teh', 'Es Teh', 3000, _minuman),
  _m('ayam_jukut', 'air_mineral', 'Air Mineral', 3000, _minuman),
  _m('ayam_jukut', 'nutrisari', 'Nutrisari', 4000, _minuman),
  _m('ayam_jukut', 'marimas', 'Marimas', 3000, _minuman),
  _m('ayam_jukut', 'kopi_kemasan', 'Kopi Kemasan', 5000, _minuman, deskripsi: _ketKopi),

  // ===== 4. Kantin Ayam Geprek =====
  _m('ayam_geprek', 'ayam_geprek', 'Ayam Geprek', 15000, _utama),
  _m('ayam_geprek', 'kwetiau', 'Kwetiau', 15000, _utama),
  _m('ayam_geprek', 'nasi_goreng', 'Nasi Goreng', 15000, _utama),
  _m('ayam_geprek', 'seblak', 'Seblak', 12000, _utama),
  _m('ayam_geprek', 'es_teh', 'Es Teh', 3000, _minuman),
  _m('ayam_geprek', 'air_mineral', 'Air Mineral', 3000, _minuman),
  _m('ayam_geprek', 'nutrisari', 'Nutrisari', 4000, _minuman),
  _m('ayam_geprek', 'marimas', 'Marimas', 3000, _minuman),
  _m('ayam_geprek', 'kopi_kemasan', 'Kopi Kemasan', 5000, _minuman, deskripsi: _ketKopi),

  // ===== 5. Kantin Ayam Katsu =====
  _m('ayam_katsu', 'nasi_katsu_mayo', 'Nasi Ayam Katsu Mayo', 18000, _utama),
  _m('ayam_katsu', 'nasi_katsu_asam_manis', 'Nasi Ayam Katsu Asam Manis', 18000, _utama),
  _m('ayam_katsu', 'pangsit', 'Pangsit Goreng/Kuah', 10000, _utama),
  _m('ayam_katsu', 'wonton', 'Wonton', 10000, _utama),
  _m('ayam_katsu', 'nasi_goreng', 'Nasi Goreng', 15000, _utama),
  _m('ayam_katsu', 'kentang_goreng', 'Kentang Goreng', 8000, _camilan),
  _m('ayam_katsu', 'es_teh', 'Es Teh', 3000, _minuman),
  _m('ayam_katsu', 'air_mineral', 'Air Mineral', 3000, _minuman),
  _m('ayam_katsu', 'nutrisari', 'Nutrisari', 4000, _minuman),
  _m('ayam_katsu', 'kopi_kemasan', 'Kopi Kemasan', 5000, _minuman, deskripsi: _ketKopi),
  _m('ayam_katsu', 'max_tea_tarik', 'Max Tea Tarik', 5000, _minuman),
  _m('ayam_katsu', 'milo', 'Milo', 6000, _minuman),

  // ===== 6. Kantin Lotek =====
  _m('lotek', 'tahu_masak', 'Tahu Masak', 10000, _utama),
  _m('lotek', 'lotek', 'Lotek', 12000, _utama),
  _m('lotek', 'nasi_goreng', 'Nasi Goreng', 15000, _utama),
  _m('lotek', 'nasi_ayam_geprek', 'Nasi Ayam Geprek', 16000, _utama),
  _m('lotek', 'gorengan', 'Gorengan', 2000, _camilan, deskripsi: _ketGorenganLotek),
  _m('lotek', 'es_teh', 'Es Teh', 3000, _minuman),
  _m('lotek', 'air_mineral', 'Air Mineral', 3000, _minuman),
  _m('lotek', 'nutrisari', 'Nutrisari', 4000, _minuman),
  _m('lotek', 'kopi_kemasan', 'Kopi Kemasan', 5000, _minuman, deskripsi: _ketKopi),
  _m('lotek', 'max_tea_tarik', 'Max Tea Tarik', 5000, _minuman),
  _m('lotek', 'milo', 'Milo', 6000, _minuman),

  // ===== Menu penutup: sama di semua kantin =====
  for (final kantin in _semuaKantin) ..._menuPenutup(kantin),
];