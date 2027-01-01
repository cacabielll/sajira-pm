import 'package:flutter/material.dart';

import '../../kantin/pages/detail_menu_page.dart';
import '../../kantin/widgets/kantin_card.dart'; // untuk KantinColors
import '../models/keranjang.dart';
import 'konfirmasi_pesanan_page.dart';

class KeranjangPage extends StatelessWidget {
  const KeranjangPage({super.key});

  static const _subjudul = 'Semua pilihanmu ada di sini!';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KantinColors.kuning,
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: KantinColors.latar,
                borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
              ),
              // rebuild otomatis setiap isi keranjang berubah
              child: ListenableBuilder(
                listenable: Keranjang.instance,
                builder: (context, _) {
                  final keranjang = Keranjang.instance;

                  if (keranjang.kosong) {
                    return const Center(child: Text('Keranjang masih kosong'));
                  }

                  return Column(
                    children: [
                      const SizedBox(height: 28),
                      const Text(
                        _subjudul,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: KantinColors.cokelat,
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Expanded(
                        child: GridView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 35),
                          itemCount: keranjang.items.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 14,
                            mainAxisSpacing: 14,
                            childAspectRatio: 1.25,
                          ),
                          itemBuilder: (context, i) {
                            final item = keranjang.items[i];
                            return _buildKartu(context, item);
                          },
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildTombol(context),
                      const SizedBox(height: 32),
                    ],
                  );
                },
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
            const Expanded(
              child: Text(
                'Keranjang',
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(width: 26), // penyeimbang supaya judul di tengah
          ],
        ),
      ),
    );
  }

  Widget _buildKartu(BuildContext context, ItemKeranjang item) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DetailMenuPage(menu: item.menu)),
        );
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              item.menu.gambar,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                color: Colors.black12,
                child: const Icon(Icons.restaurant,
                    color: Colors.black38, size: 28),
              ),
            ),
            // badge rating (kiri atas)
            Positioned(
              top: 6,
              left: 6,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      item.menu.rating.toStringAsFixed(1),
                      style: const TextStyle(fontSize: 10),
                    ),
                    const SizedBox(width: 2),
                    const Icon(Icons.star,
                        size: 11, color: KantinColors.kuning),
                  ],
                ),
              ),
            ),
            // badge jumlah (kanan atas), hanya kalau lebih dari 1
            if (item.jumlah > 1)
              Positioned(
                top: 6,
                right: 6,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(
                    color: KantinColors.peach,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    'x${item.jumlah}',
                    style: const TextStyle(
                      color: KantinColors.oranye,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            // badge harga (kanan bawah)
            Positioned(
              right: 6,
              bottom: 6,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: KantinColors.oranye,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  item.menu.hargaRupiah,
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

  Widget _buildTombol(BuildContext context) {
    return SizedBox(
      width: 222,
      height: 44,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const KonfirmasiPesananPage()),
          );
        },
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
    );
  }
}