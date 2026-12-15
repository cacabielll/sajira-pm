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

const String _lorem =
    'Lorem ipsum dolor sit amet consectetur. Id augue sed in tempus eget eget.';

const List<MenuKantin> daftarMenuDummy = [
  MenuKantin(
    id: 'loman_1',
    kantinId: 'loman',
    nama: 'Nasi Goreng',
    deskripsi: _lorem,
    harga: 18000,
    rating: 5.0,
    gambar: 'assets/images/menu_1.jpg',
    kategori: KategoriMenuKantin.utama,
  ),
  MenuKantin(
    id: 'loman_2',
    kantinId: 'loman',
    nama: 'Nasi Ayam Bakar',
    deskripsi: _lorem,
    harga: 20000,
    rating: 4.8,
    gambar: 'assets/images/menu_2.jpg',
    kategori: KategoriMenuKantin.utama,
  ),
  MenuKantin(
    id: 'loman_3',
    kantinId: 'loman',
    nama: 'Pecel Sayur',
    deskripsi: _lorem,
    harga: 15000,
    rating: 4.7,
    gambar: 'assets/images/menu_3.jpg',
    kategori: KategoriMenuKantin.utama,
  ),
  MenuKantin(
    id: 'loman_4',
    kantinId: 'loman',
    nama: 'Tahu Crispy',
    deskripsi: _lorem,
    harga: 8000,
    rating: 4.6,
    gambar: 'assets/images/menu_4.jpg',
    kategori: KategoriMenuKantin.camilan,
  ),
  MenuKantin(
    id: 'loman_5',
    kantinId: 'loman',
    nama: 'Es Puding Coklat',
    deskripsi: _lorem,
    harga: 10000,
    rating: 4.9,
    gambar: 'assets/images/menu_5.jpg',
    kategori: KategoriMenuKantin.penutup,
  ),
  MenuKantin(
    id: 'loman_6',
    kantinId: 'loman',
    nama: 'Es Teh Manis',
    deskripsi: _lorem,
    harga: 5000,
    rating: 4.5,
    gambar: 'assets/images/menu_6.jpg',
    kategori: KategoriMenuKantin.minuman,
  ),
];