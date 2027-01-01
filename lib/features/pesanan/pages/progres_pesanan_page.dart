import 'package:flutter/material.dart';

import '../../kantin/widgets/kantin_card.dart'; // untuk KantinColors
import '../models/keranjang.dart'; // untuk formatRupiah
import '../models/pesanan.dart';

class _Langkah {
  final StatusPesanan status;
  final IconData ikon;
  final String judul;
  final String keterangan;

  const _Langkah(this.status, this.ikon, this.judul, this.keterangan);
}

const _daftarLangkah = [
  _Langkah(
    StatusPesanan.menungguKonfirmasi,
    Icons.hourglass_empty,
    'Menunggu Konfirmasi',
    'Penjual sedang mengecek pesananmu',
  ),
  _Langkah(
    StatusPesanan.sedangDisiapkan,
    Icons.restaurant,
    'Sedang Disiapkan',
    'Pesananmu sedang dibuat',
  ),
  _Langkah(
    StatusPesanan.siapDiambil,
    Icons.shopping_bag_outlined,
    'Siap Diambil',
    'Ambil pesananmu di kantin',
  ),
  _Langkah(
    StatusPesanan.selesai,
    Icons.check_circle_outline,
    'Selesai',
    'Terima kasih sudah memesan!',
  ),
];

class ProgresPesananPage extends StatelessWidget {
  final String pesananId;

  const ProgresPesananPage({super.key, required this.pesananId});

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
              // rebuild otomatis kalau status pesanan berubah
              child: ListenableBuilder(
                listenable: RiwayatPesanan.instance,
                builder: (context, _) {
                  final p = RiwayatPesanan.instance.cari(pesananId);

                  if (p == null) {
                    return const Center(child: Text('Pesanan tidak ditemukan'));
                  }

                  return SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(35, 30, 35, 40),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildKartuKode(p),
                        const SizedBox(height: 26),
                        _judul('Status Pesanan'),
                        const SizedBox(height: 14),
                        if (p.dibatalkan)
                          _buildBannerBatal(p)
                        else
                          _buildStepper(p),
                        const SizedBox(height: 22),
                        _garis(),
                        const SizedBox(height: 18),
                        _judul('Rincian Pesanan'),
                        const SizedBox(height: 12),
                        _buildRincian(p),
                        if (p.catatan.isNotEmpty) ...[
                          const SizedBox(height: 18),
                          _judul('Catatan'),
                          const SizedBox(height: 6),
                          Text(
                            p.catatan,
                            style: const TextStyle(
                              color: KantinColors.cokelat,
                              fontSize: 12,
                            ),
                          ),
                        ],
                        if (p.aktif) ...[
                          const SizedBox(height: 28),
                          // SEMENTARA: tombol demo untuk memajukan status.
                          // Hapus kalau status sudah datang dari penjual/server.
                          Center(
                            child: TextButton(
                              onPressed: () =>
                                  RiwayatPesanan.instance.majukanStatus(p.id),
                              child: const Text(
                                '(Demo) Majukan status',
                                style: TextStyle(color: KantinColors.oranye),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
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
                'Progres Pesanan',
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

  Widget _judul(String teks) {
    return Text(
      teks,
      style: const TextStyle(
        color: KantinColors.cokelat,
        fontSize: 17,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  Widget _garis() {
    return Divider(
      height: 1,
      thickness: 1,
      color: KantinColors.oranye.withValues(alpha: 0.2),
    );
  }

  Widget _buildKartuKode(Pesanan p) {
    final siap = p.status == StatusPesanan.siapDiambil;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(22, 18, 22, 18),
      decoration: BoxDecoration(
        color: KantinColors.oranye,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        children: [
          const Text(
            'Kode Pengambilan',
            style: TextStyle(color: Colors.white, fontSize: 12),
          ),
          const SizedBox(height: 6),
          Text(
            p.kodePengambilan,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 34,
              fontWeight: FontWeight.w800,
              letterSpacing: 3,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            siap
                ? 'Pesananmu sudah siap! Tunjukkan kode ini ke penjual.'
                : 'Tunjukkan kode ini ke penjual saat mengambil pesanan.',
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white, fontSize: 11),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: BoxDecoration(
              color: KantinColors.kuning,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              'Ambil pukul ${p.waktuAmbil}  •  Order No. ${p.id}',
              style: const TextStyle(
                color: KantinColors.cokelat,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBannerBatal(Pesanan p) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: KantinColors.peach,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const Icon(Icons.cancel_outlined, color: KantinColors.oranye),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Pesanan dibatalkan',
                  style: TextStyle(
                    color: KantinColors.oranye,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (p.alasanBatal != null)
                  Text(
                    p.alasanBatal!,
                    style: const TextStyle(
                      color: KantinColors.cokelat,
                      fontSize: 12,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepper(Pesanan p) {
    final sekarang = p.status.index; // 0..3

    return Column(
      children: [
        for (var i = 0; i < _daftarLangkah.length; i++)
          _buildLangkah(
            _daftarLangkah[i],
            // "selesai" artinya semua langkah sudah lewat
            selesai: p.selesai || i < sekarang,
            aktif: !p.selesai && i == sekarang,
            terakhir: i == _daftarLangkah.length - 1,
          ),
      ],
    );
  }

  Widget _buildLangkah(
    _Langkah l, {
    required bool selesai,
    required bool aktif,
    required bool terakhir,
  }) {
    final menyala = selesai || aktif;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 34,
            child: Column(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: menyala ? KantinColors.oranye : KantinColors.peach,
                    shape: BoxShape.circle,
                    border: aktif
                        ? Border.all(color: KantinColors.kuning, width: 3)
                        : null,
                  ),
                  child: Icon(
                    selesai ? Icons.check : l.ikon,
                    size: 17,
                    color: menyala ? Colors.white : KantinColors.oranye,
                  ),
                ),
                if (!terakhir)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: selesai
                          ? KantinColors.oranye
                          : KantinColors.peach,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: terakhir ? 0 : 22, top: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.judul,
                    style: TextStyle(
                      color: menyala
                          ? KantinColors.cokelat
                          : KantinColors.cokelat.withValues(alpha: 0.5),
                      fontSize: 15,
                      fontWeight: aktif ? FontWeight.w800 : FontWeight.w600,
                    ),
                  ),
                  Text(
                    l.keterangan,
                    style: TextStyle(
                      color: KantinColors.cokelat
                          .withValues(alpha: menyala ? 0.9 : 0.45),
                      fontSize: 11,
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

  Widget _buildRincian(Pesanan p) {
    Widget baris(String kiri, String kanan, {bool tebal = false}) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                kiri,
                style: TextStyle(
                  color: KantinColors.cokelat,
                  fontSize: tebal ? 16 : 13,
                  fontWeight: tebal ? FontWeight.w800 : FontWeight.w500,
                ),
              ),
            ),
            Text(
              kanan,
              style: TextStyle(
                color: KantinColors.cokelat,
                fontSize: tebal ? 16 : 13,
                fontWeight: tebal ? FontWeight.w800 : FontWeight.w600,
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        for (final item in p.items)
          baris('${item.jumlah}x  ${item.menu.nama}',
              formatRupiah(item.totalHarga)),
        const SizedBox(height: 4),
        _garis(),
        const SizedBox(height: 10),
        baris('Subtotal', formatRupiah(p.subtotal)),
        baris('Pajak', formatRupiah(p.pajak)),
        const SizedBox(height: 4),
        baris('Total', formatRupiah(p.total), tebal: true),
        baris('Pembayaran', p.metodeBayar),
      ],
    );
  }
}