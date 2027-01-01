import 'package:flutter/material.dart';

import '../../kantin/widgets/kantin_card.dart'; // untuk KantinColors
import '../models/keranjang.dart'; // untuk formatRupiah
import '../models/pesanan.dart';
import 'detail_pesanan_page.dart';
import 'progres_pesanan_page.dart';

enum _Tab { aktif, selesai, dibatalkan }

class PesanankuPage extends StatefulWidget {
  const PesanankuPage({super.key});

  @override
  State<PesanankuPage> createState() => _PesanankuPageState();
}

class _PesanankuPageState extends State<PesanankuPage> {
  static const _alasanBatal = [
    'Ingin mengubah detail pesanan',
    'Berubah pikiran / tidak jadi beli',
    'Menemukan harga yang lebih murah',
    'Penjual terlalu lama memproses',
  ];

  _Tab _tab = _Tab.aktif;

  List<Pesanan> _dataTab(RiwayatPesanan r) {
    switch (_tab) {
      case _Tab.aktif:
        return r.daftarAktif;
      case _Tab.selesai:
        return r.daftarSelesai;
      case _Tab.dibatalkan:
        return r.daftarBatal;
    }
  }

  void _bukaProgres(Pesanan p) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ProgresPesananPage(pesananId: p.id)),
    );
  }

  void _bukaDetail(Pesanan p) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailPesananPage(pesananId: p.id)),
    );
  }

  void _bukaPembatalan(Pesanan p) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Batalkan Pesanan',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 4),
              const Text(
                'Pilih alasan mengapa kamu ingin membatalkan pesanan ini:',
                style: TextStyle(fontSize: 12),
              ),
              const SizedBox(height: 8),
              for (final alasan in _alasanBatal)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(alasan, style: const TextStyle(fontSize: 14)),
                  trailing: const Icon(Icons.chevron_right,
                      color: KantinColors.oranye),
                  onTap: () {
                    RiwayatPesanan.instance.batalkan(p.id, alasan);
                    Navigator.pop(ctx);
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        const SnackBar(
                          content: Text('Pesanan dibatalkan'),
                          backgroundColor: KantinColors.oranye,
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                  },
                ),
            ],
          ),
        );
      },
    );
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
              // rebuild otomatis setiap ada pesanan berubah
              child: ListenableBuilder(
                listenable: RiwayatPesanan.instance,
                builder: (context, _) {
                  final data = _dataTab(RiwayatPesanan.instance);

                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(35, 28, 35, 0),
                        child: _buildTab(),
                      ),
                      const SizedBox(height: 18),
                      Expanded(
                        child: data.isEmpty
                            ? const Center(child: Text('Belum ada pesanan'))
                            : ListView.builder(
                                padding:
                                    const EdgeInsets.fromLTRB(35, 0, 35, 40),
                                itemCount: data.length,
                                itemBuilder: (context, i) =>
                                    _buildKartu(data[i]),
                              ),
                      ),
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
    final bisaKembali = Navigator.canPop(context);

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(35, 40, 35, 28),
        child: Row(
          children: [
            // tombol kembali hanya muncul kalau halaman ini dibuka dari halaman lain
            if (bisaKembali) ...[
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
              const SizedBox(width: 14),
            ],
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Pesananku',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    'Pantau Pesananmu Disini',
                    style: TextStyle(
                      color: KantinColors.oranye,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTab() {
    Widget tab(String label, _Tab nilai) {
      final aktif = _tab == nilai;
      return Expanded(
        child: GestureDetector(
          onTap: () => setState(() => _tab = nilai),
          child: Container(
            height: 24,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: aktif ? KantinColors.oranye : KantinColors.peach,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              label,
              style: TextStyle(
                color: aktif ? Colors.white : KantinColors.oranye,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      );
    }

    return Row(
      children: [
        tab('Aktif', _Tab.aktif),
        const SizedBox(width: 10),
        tab('Selesai', _Tab.selesai),
        const SizedBox(width: 10),
        tab('Dibatalkan', _Tab.dibatalkan),
      ],
    );
  }

  Widget _buildKartu(Pesanan p) {
    final foto = p.items.first.menu.gambar;

    return GestureDetector(
      // SEMENTARA: tahan kartu untuk simulasi status maju.
      // Hapus kalau status sudah datang dari penjual/server.
      onLongPress: () => RiwayatPesanan.instance.majukanStatus(p.id),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: SizedBox(
              height: 106,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: SizedBox(
                      width: 72,
                      height: 106,
                      child: Image.asset(
                        foto,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Container(
                          color: Colors.black12,
                          child: const Icon(Icons.restaurant,
                              color: Colors.black38, size: 26),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: _buildInfo(p)),
                ],
              ),
            ),
          ),
          Divider(
            height: 1,
            thickness: 1,
            color: KantinColors.oranye.withValues(alpha: 0.2),
          ),
        ],
      ),
    );
  }

  Widget _buildInfo(Pesanan p) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                p.namaRingkas,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: KantinColors.cokelat,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(width: 6),
            Text(
              formatRupiah(p.total),
              style: const TextStyle(
                color: KantinColors.oranye,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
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
            Text(
              '${p.jumlahItem} item',
              style: const TextStyle(
                color: KantinColors.cokelat,
                fontSize: 11,
              ),
            ),
          ],
        ),
        const Spacer(),
        _buildAksi(p),
      ],
    );
  }

  Widget _buildAksi(Pesanan p) {
    if (p.aktif) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _pil('Batalkan', () => _bukaPembatalan(p), utama: false),
          _pil('Lihat Progres', () => _bukaProgres(p), utama: true),
        ],
      );
    }

    if (p.selesai) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Row(
            children: [
              Icon(Icons.check_circle_outline,
                  size: 14, color: KantinColors.oranye),
              SizedBox(width: 4),
              Text(
                'Pesanan selesai',
                style: TextStyle(color: KantinColors.oranye, fontSize: 11),
              ),
            ],
          ),
          _pil('Lihat Detail', () => _bukaDetail(p), utama: true),
        ],
      );
    }

    // dibatalkan
    return Row(
      children: [
        const Icon(Icons.cancel_outlined,
            size: 14, color: KantinColors.oranye),
        const SizedBox(width: 4),
        const Text(
          'Pesanan dibatalkan',
          style: TextStyle(color: KantinColors.oranye, fontSize: 11),
        ),
        const Spacer(),
        _pil('Lihat Progres', () => _bukaProgres(p), utama: false),
      ],
    );
  }

  Widget _pil(String label, VoidCallback onTap, {required bool utama}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 102,
        height: 24,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: utama ? KantinColors.oranye : KantinColors.peach,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: utama ? Colors.white : KantinColors.oranye,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}