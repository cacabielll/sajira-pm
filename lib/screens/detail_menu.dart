import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class DetailMenuScreen extends StatefulWidget {
  final String nama;
  final String harga;
  final String img;
  final String kantin;

  const DetailMenuScreen({
    super.key,
    required this.nama,
    required this.harga,
    required this.img,
    required this.kantin,
  });

  @override
  State<DetailMenuScreen> createState() => _DetailMenuScreenState();
}

class _DetailMenuScreenState extends State<DetailMenuScreen> {
  int _jumlah = 1;
  String _jamAmbil = '12:00';
  final _slotJam = const ['12:00', '12:15', '12:30', '13:00'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Detail Menu')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Foto Makanan
            SizedBox(
              width: double.infinity,
              height: 230,
              child: Image.network(
                widget.img,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: AppColors.accentPeach,
                  child: const Icon(
                    Icons.restaurant,
                    size: 64,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nama Kantin & Rating
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        widget.kantin,
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.accentPeach,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.star,
                              color: AppColors.primary,
                              size: 15,
                            ),
                            SizedBox(width: 4),
                            Text(
                              '5.0',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),

                  // Nama Menu & Harga
                  Text(
                    widget.nama,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.harga,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Atur Jumlah Pesanan
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Jumlah Porsi',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                            onPressed: () {
                              if (_jumlah > 1) setState(() => _jumlah--);
                            },
                            icon: const Icon(
                              Icons.remove_circle_outline,
                              color: AppColors.primary,
                            ),
                          ),
                          Text(
                            '$_jumlah',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            onPressed: () => setState(() => _jumlah++),
                            icon: const Icon(
                              Icons.add_circle,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Pilihan Jam Ambil (Pre-Order)
                  const Text(
                    'Pilih Jam Ambil (Tanpa Antre)',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: _slotJam.map((jam) {
                      final terpilih = _jamAmbil == jam;
                      return ChoiceChip(
                        label: Text(jam),
                        selected: terpilih,
                        selectedColor: AppColors.primary,
                        backgroundColor: AppColors.accentPeach,
                        labelStyle: TextStyle(
                          color: terpilih
                              ? Colors.white
                              : AppColors.textPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                        onSelected: (_) => setState(() => _jamAmbil = jam),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 28),

                  // Tombol Pesan
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '${_jumlah}x ${widget.nama} (ambil $_jamAmbil) masuk keranjang!'
                            ),
                          ),
                        );
                        Navigator.pop(context);
                      },
                      child: const Text('+ Tambah ke Keranjang'),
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
}
