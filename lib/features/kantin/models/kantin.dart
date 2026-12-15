enum KategoriMenu { makanan, minuman }

class Kantin {
  final String id;
  final String nama;
  final String jamBuka;
  final String jamTutup;
  final String gambar;
  final List<KategoriMenu> kategori;

  const Kantin({
    required this.id,
    required this.nama,
    required this.jamBuka,
    required this.jamTutup,
    required this.gambar,
    required this.kategori,
  });
}

const List<Kantin> daftarKantinDummy = [
  Kantin(
    id: 'loman',
    nama: 'Kantin Khas Loman',
    jamBuka: '07.00',
    jamTutup: '16.00',
    gambar: 'assets/images/kantin_loman.jpg',
    kategori: [KategoriMenu.makanan, KategoriMenu.minuman],
  ),
  Kantin(
    id: 'mie_academy',
    nama: 'Kantin Mie Academy',
    jamBuka: '07.00',
    jamTutup: '17.00',
    gambar: 'assets/images/kantin_mie_academy.jpg',
    kategori: [KategoriMenu.makanan, KategoriMenu.minuman],
  ),
  Kantin(
    id: 'ayam_jukut',
    nama: 'Kantin Ayam Jukut',
    jamBuka: '07.00',
    jamTutup: '16.00',
    gambar: 'assets/images/kantin_ayam_jukut.jpg',
    kategori: [KategoriMenu.makanan, KategoriMenu.minuman], // minuman: jus
  ),
  Kantin(
    id: 'ayam_geprek',
    nama: 'Kantin Ayam Geprek',
    jamBuka: '07.00',
    jamTutup: '16.00',
    gambar: 'assets/images/kantin_ayam_geprek.jpg',
    kategori: [KategoriMenu.makanan, KategoriMenu.minuman],
  ),
  Kantin(
    id: 'ayam_katsu',
    nama: 'Kantin Ayam Katsu',
    jamBuka: '07.00',
    jamTutup: '15.30',
    gambar: 'assets/images/kantin_ayam_katsu.jpg',
    kategori: [KategoriMenu.makanan, KategoriMenu.minuman],
  ),
  Kantin(
    id: 'lotek',
    nama: 'Kantin Lotek',
    jamBuka: '07.00',
    jamTutup: '15.00',
    gambar: 'assets/images/kantin_lotek.jpg',
    kategori: [KategoriMenu.makanan, KategoriMenu.minuman],
  ),
];