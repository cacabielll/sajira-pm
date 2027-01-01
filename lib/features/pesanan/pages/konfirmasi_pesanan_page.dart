import 'package:flutter/material.dart';
import 'package:sajira/theme/app_theme.dart';

import '../../kantin/widgets/kantin_card.dart'; // untuk KantinColors
import '../models/keranjang.dart';
import '../models/pesanan.dart';
import 'pesananku_page.dart';

class KonfirmasiPesananPage extends StatefulWidget {
  const KonfirmasiPesananPage({super.key});

  @override
  State<KonfirmasiPesananPage> createState() => _KonfirmasiPesananPageState();
}

class _KonfirmasiPesananPageState extends State<KonfirmasiPesananPage> {
  static const int _estimasiMenit = 25;

  // slot jam ambil: mulai jam 10.00, selisih 1 jam
  static const int _jamMulai = 10;
  static const int _jarakSlotJam = 1;
  static const int _jumlahSlot = 6; // 10.00 sampai 15.00

  // waktu pesanan dibuat, ditampilkan di tiap item seperti di Figma
  final DateTime _waktuPesan = DateTime.now();
  final _catatanC = TextEditingController();
  String? _waktuAmbil; // contoh: "12.00", null = belum dipilih

  @override
  void dispose() {
    _catatanC.dispose();
    super.dispose();
  }

  String get _tanggal => formatTanggalWaktu(_waktuPesan);

  /// ["10.00", "11.00", "12.00", ...]
  List<String> get _slotWaktu {
    return List.generate(_jumlahSlot, (i) {
      final jam = _jamMulai + _jarakSlotJam * i;
      return '${jam.toString().padLeft(2, '0')}.00';
    });
  }

  void _bukaPilihWaktu() {
    final slot = _slotWaktu;

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surface,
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
                'Pilih Waktu Ambil',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 4),
              const Text(
                'Pilih jam ambil supaya tidak mengantre.',
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final jam in slot)
                    ChoiceChip(
                      label: Text(jam),
                      selected: _waktuAmbil == jam,
                      selectedColor: KantinColors.oranye,
                      labelStyle: TextStyle(
                        color: _waktuAmbil == jam
                            ? Colors.white
                            : AppColors.textPrimary,
                      ),
                      onSelected: (_) {
                        setState(() => _waktuAmbil = jam);
                        Navigator.pop(ctx);
                      },
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  void _bayar() {
    if (_waktuAmbil == null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text('Pilih waktu ambil dulu ya'),
            backgroundColor: KantinColors.oranye,
            behavior: SnackBarBehavior.floating,
          ),
        );
      return;
    }

    RiwayatPesanan.instance.buatDariKeranjang(
      waktuAmbil: _waktuAmbil!,
      catatan: _catatanC.text.trim(),
    );

    // buka Pesananku, halaman keranjang dan konfirmasi dibuang dari tumpukan
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const PesanankuPage()),
      (route) => route.isFirst,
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
              // rebuild otomatis setiap isi keranjang berubah
              child: ListenableBuilder(
                listenable: Keranjang.instance,
                builder: (context, _) {
                  final keranjang = Keranjang.instance;

                  if (keranjang.kosong) {
                    return const Center(child: Text('Keranjang masih kosong'));
                  }

                  return SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(35, 30, 35, 40),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildJudulPesanan(),
                        const SizedBox(height: 12),
                        _garis(),
                        const SizedBox(height: 18),
                        for (final item in keranjang.items) ...[
                          _buildItem(item),
                          const SizedBox(height: 18),
                        ],
                        _garis(),
                        const SizedBox(height: 16),
                        _buildMetodePembayaran(),
                        const SizedBox(height: 18),
                        _buildEstimasi(),
                        const SizedBox(height: 12),
                        _garis(),
                        const SizedBox(height: 16),
                        _judul('Tambah Catatan'),
                        const SizedBox(height: 10),
                        _buildKolomCatatan(),
                        const SizedBox(height: 18),
                        _judul('Waktu Ambil'),
                        const SizedBox(height: 10),
                        _buildKolomWaktuAmbil(),
                        const SizedBox(height: 18),
                        _garis(),
                        const SizedBox(height: 14),
                        _barisHarga('Subtotal', keranjang.subtotal),
                        const SizedBox(height: 6),
                        _barisHarga('Pajak', keranjang.pajak),
                        const SizedBox(height: 14),
                        _garis(),
                        const SizedBox(height: 14),
                        _barisHarga('Total', keranjang.total),
                        const SizedBox(height: 28),
                        _buildTombolBayar(),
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
                'Konfirmasi Pesanan',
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

  Widget _buildJudulPesanan() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _judul('Pesanan'),
        _pil('Edit', () {
          // TODO: mode edit pesanan
        }, lebar: 86),
      ],
    );
  }

  Widget _buildItem(ItemKeranjang item) {
    return SizedBox(
      height: 106,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: SizedBox(
              width: 78,
              height: 106,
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
          const SizedBox(width: 12),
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
                Text(
                  _tanggal,
                  style: const TextStyle(
                    color: KantinColors.cokelat,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 8),
                _pil('Batalkan', () {
                  Keranjang.instance.hapus(item.menu.id);
                }, lebar: 102),
                const Spacer(),
                Align(
                  alignment: Alignment.centerRight,
                  child: _buildJumlah(item),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildJumlah(ItemKeranjang item) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _tombolBulat(
          Icons.remove,
          KantinColors.peach,
          KantinColors.oranye,
          () => Keranjang.instance.kurang(item.menu.id),
        ),
        const SizedBox(width: 8),
        Text(
          '${item.jumlah}',
          style: const TextStyle(
            color: KantinColors.cokelat,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(width: 8),
        _tombolBulat(
          Icons.add,
          KantinColors.oranye,
          Colors.white,
          () => Keranjang.instance.tambah(item.menu),
        ),
      ],
    );
  }

  Widget _tombolBulat(
    IconData icon,
    Color latar,
    Color warnaIkon,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        // area sentuh lebih besar dari lingkarannya
        padding: const EdgeInsets.all(4),
        child: Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(color: latar, shape: BoxShape.circle),
          child: Icon(icon, size: 11, color: warnaIkon),
        ),
      ),
    );
  }

  Widget _buildMetodePembayaran() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _judul('Metode Pembayaran'),
            _pil('Edit', () {
              // TODO: ganti metode pembayaran
            }, lebar: 86),
          ],
        ),
        const SizedBox(height: 8),
        const Row(
          children: [
            Icon(Icons.credit_card_outlined,
                size: 30, color: KantinColors.oranye),
            SizedBox(width: 8),
            Text(
              'QRIS',
              style: TextStyle(color: KantinColors.cokelat, fontSize: 12),
            ),
            Spacer(),
            Text(
              '0832-****-**45',
              style: TextStyle(color: KantinColors.cokelat, fontSize: 12),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildEstimasi() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _judul('Estimasi Pesanan'),
        const Text(
          '$_estimasiMenit menit',
          style: TextStyle(
            color: KantinColors.oranye,
            fontSize: 16,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }

  InputDecoration _dekorasiIsian(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        color: AppColors.textSecondary,
        fontSize: 12,
      ),
      filled: true,
      fillColor: AppColors.inputField,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: const BorderSide(color: KantinColors.oranye, width: 1.5),
      ),
    );
  }

  Widget _buildKolomCatatan() {
    return TextField(
      controller: _catatanC,
      minLines: 4,
      maxLines: 4,
      style: const TextStyle(fontSize: 12, color: KantinColors.cokelat),
      decoration: _dekorasiIsian('Catatan untuk penjual...'),
    );
  }

  Widget _buildKolomWaktuAmbil() {
    final terpilih = _waktuAmbil != null;

    return GestureDetector(
      onTap: _bukaPilihWaktu,
      child: Container(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: AppColors.inputField,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                terpilih ? _waktuAmbil! : 'Pilih waktu ambil...',
                style: TextStyle(
                  fontSize: 12,
                  color: terpilih
                      ? KantinColors.cokelat
                      : AppColors.textSecondary,
                ),
              ),
            ),
            const Icon(Icons.access_time,
                size: 18, color: KantinColors.oranye),
          ],
        ),
      ),
    );
  }

  Widget _pil(String label, VoidCallback onTap, {required double lebar}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: lebar,
        height: 24,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: KantinColors.peach,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          style: const TextStyle(
            color: KantinColors.oranye,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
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

  Widget _buildTombolBayar() {
    return Center(
      child: SizedBox(
        width: 222,
        height: 44,
        child: ElevatedButton(
          onPressed: _bayar,
          style: ElevatedButton.styleFrom(
            backgroundColor: KantinColors.oranye,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: const StadiumBorder(),
            padding: EdgeInsets.zero,
          ),
          child: const Text(
            'Bayar Sekarang',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
        ),
      ),
    );
  }
}