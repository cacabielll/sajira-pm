import 'package:flutter/material.dart';

import '../../kantin/widgets/kantin_card.dart'; // untuk KantinColors
import '../models/keranjang.dart';
import '../models/pesanan.dart';
import 'keranjang_page.dart';

class DetailPesananPage extends StatelessWidget {
  final String pesananId;

  const DetailPesananPage({super.key, required this.pesananId});

  /// Masukkan semua item pesanan ini ke keranjang, lalu buka keranjang.
  void _pesanLagi(BuildContext context, Pesanan p) {
    final keranjang = Keranjang.instance;
    for (final item in p.items) {
      for (var i = 0; i < item.jumlah; i++) {
        keranjang.tambah(item.menu);
      }
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const KeranjangPage()),
    );
  }

  String _labelStatus(Pesanan p) {
    if (p.selesai) return 'Pesanan selesai';
    if (p.dibatalkan) return 'Pesanan dibatalkan';
    return p.status.label;
  }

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
                        Text(
                          'Order No. ${p.id}',
                          style: const TextStyle(
                            color: KantinColors.cokelat,
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          formatTanggalWaktu(p.waktuPesan),
                          style: const TextStyle(
                            color: KantinColors.cokelat,
                            fontSize: 11,
                          ),
                        ),
                        const SizedBox(height: 12),
                        _garis(),
                        const SizedBox(height: 18),
                        for (final item in p.items) ...[
                          _buildItem(item, p),
                          const SizedBox(height: 18),
                        ],
                        _garis(),
                        const SizedBox(height: 16),
                        _barisHarga('Subtotal', p.subtotal),
                        const SizedBox(height: 6),
                        _barisHarga('Pajak', p.pajak),
                        const SizedBox(height: 16),
                        _garis(),
                        const SizedBox(height: 16),
                        _barisHarga('Total', p.total),
                        const SizedBox(height: 36),
                        _buildTombol(context, p),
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
                'Detail Pesanan',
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

  Widget _buildItem(ItemPesanan item, Pesanan p) {
    return SizedBox(
      height: 108,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: SizedBox(
              width: 72,
              height: 108,
              child: Image.asset(
                item.menu.gambar,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  color: Colors.black12,
                  child: const Icon(Icons.restaurant,
                      color: Colors.black38, size: 26),
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.menu.nama,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: KantinColors.cokelat,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        formatTanggalWaktu(p.waktuPesan),
                        style: const TextStyle(
                          color: KantinColors.cokelat,
                          fontSize: 11,
                        ),
                      ),
                    ),
                    // jumlah porsi (hanya tampilan, riwayat tidak bisa diubah)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: KantinColors.peach,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        'x${item.jumlah}',
                        style: const TextStyle(
                          color: KantinColors.oranye,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(
                      p.dibatalkan
                          ? Icons.cancel_outlined
                          : Icons.check_circle_outline,
                      size: 14,
                      color: KantinColors.oranye,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      _labelStatus(p),
                      style: const TextStyle(
                        color: KantinColors.oranye,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    formatRupiah(item.totalHarga),
                    style: const TextStyle(
                      color: KantinColors.oranye,
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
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

  Widget _barisHarga(String label, int nilai) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: KantinColors.cokelat,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          formatRupiah(nilai),
          style: const TextStyle(
            color: KantinColors.cokelat,
            fontSize: 16,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }

  Widget _buildTombol(BuildContext context, Pesanan p) {
    return Center(
      child: SizedBox(
        width: 222,
        height: 44,
        child: ElevatedButton(
          onPressed: () => _pesanLagi(context, p),
          style: ElevatedButton.styleFrom(
            backgroundColor: KantinColors.oranye,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: const StadiumBorder(),
            padding: EdgeInsets.zero,
          ),
          child: const Text(
            'Pesan Lagi',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
        ),
      ),
    );
  }
}