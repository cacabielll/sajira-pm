import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final TextEditingController _pesanController = TextEditingController();

  // Daftar saran cepat (Quick Prompt Chips)
  final List<String> _saranCepat = [
    'Rekomendasi makan siang hemat',
    'Pesan menu favoritku',
    'Cek status pesanan aktif',
  ];

  // Riwayat percakapan awal antara Rasa dan pengguna
  final List _daftarPesan = [
    {
      'isUser': false,
      'teks': 'Halo! Aku Rasa, asisten kantinmu. Mau pesan makanan apa tanpa antre hari ini?',
      'rekomendasi': null,
    },
  ];

  void _kirimPesan(String teks) {
    final isi = teks.trim();
    if (isi.isEmpty) return;

    setState(() {
      // 1. Tambahkan gelembung pesan pengguna
      _daftarPesan.add({'isUser': true, 'teks': isi, 'rekomendasi': null});

      // 2. Simulasi balasan otomatis AI Rasa + kartu menu
      if (isi.toLowerCase().contains('status')) {
        _daftarPesan.add({
          'isUser': false,
          'teks': 'Pesanan #SJR-104 (Ayam Geprek Sambal Matah) sedang disiapkan kantin. Estimasi siap diambil pukul 12:15 WIB.',
          'rekomendasi': null,
        });
      } else {
        _daftarPesan.add({
          'isUser': false,
          'teks': 'Ini rekomendasi pas buat jam istirahatmu, siap diambil tanpa antre:',
          'rekomendasi': {
            'nama': 'Nasi Ayam Geprek + Es Teh',
            'kantin': 'Kantin Bu Siti • Blok A',
            'harga': 'Rp 15.000',
          },
        });
      }
    });

    _pesanController.clear();
  }

  @override
  void dispose() {
    _pesanController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5CB58),
        elevation: 0,
        title: Row(
          children: [
            ClipOval(
              child: Image.asset(
                'assets/images/maskot_rasa.png',
                width: 36,
                height: 36,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const CircleAvatar(
                      radius: 18,
                      backgroundColor: Color(0xFFE95322),
                      child: Icon(
                        Icons.smart_toy,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
              ),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tanya Rasa',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF391713),
                  ),
                ),
                Text(
                  'Asisten Pre-Order Kantin',
                  style: TextStyle(fontSize: 12, color: Color(0xFF391713)),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Menuju halaman Keranjang')),
              );
            },
            icon: const Icon(
              Icons.shopping_bag_outlined,
              color: Color(0xFF391713),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // 1. Ringkasan Streak & Pesanan Aktif di Bagian Atas
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: const BoxDecoration(
              color: Color(0xFFFFDECF),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '🔥 Streak Hari ke-4 • 2 hari lagi kupon!',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: Color(0xFF391713),
                  ),
                ),
                Text(
                  '1 Aktif',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: Color(0xFFE95322),
                  ),
                ),
              ],
            ),
          ),

          // 2. Area Gelembung Obrolan (Chat Bubbles)
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _daftarPesan.length,
              itemBuilder: (context, index) {
                final pesan = _daftarPesan[index];
                final bool isUser = pesan['isUser'] as bool;
                final Map<String, String>? menu =
                    pesan['rekomendasi'] as Map<String, String>?;

                return Align(
                  alignment: isUser
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(14),
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.78,
                    ),
                    decoration: BoxDecoration(
                      color: isUser ? const Color(0xFFE95322) : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          pesan['teks'] as String,
                          style: TextStyle(
                            fontSize: 15,
                            color: isUser
                                ? Colors.white
                                : const Color(0xFF391713),
                          ),
                        ),
                        // Kartu Rekomendasi Menu Interaktif di dalam Chat Rasa
                        if (menu != null) ...[
                          const SizedBox(height: 10),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF8F8F8),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: const Color(0xFFF5CB58),
                                width: 1.2,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  menu['nama']!,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                    color: Color(0xFF391713),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  menu['kantin']!,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFF7C7C7C),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      menu['harga']!,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                        color: Color(0xFFE95322),
                                      ),
                                    ),
                                    ElevatedButton(
                                      onPressed: () {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              '${menu['nama']} masuk ke keranjang!',
                                            ),
                                          ),
                                        );
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(
                                          0xFFE95322,
                                        ),
                                        foregroundColor: Colors.white,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 14,
                                          vertical: 6,
                                        ),
                                        minimumSize: Size.zero,
                                      ),
                                      child: const Text('+ Pesan'),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // 3. Tombol Saran Cepat (Quick Prompt Chips)
          SizedBox(
            height: 44,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: _saranCepat.length,
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                return ActionChip(
                  backgroundColor: const Color(0xFFFFDECF),
                  side: BorderSide.none,
                  label: Text(
                    _saranCepat[index],
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF391713),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onPressed: () => _kirimPesan(_saranCepat[index]),
                );
              },
            ),
          ),

          // 4. Kotak Ketik Pesan ke Rasa
          Container(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _pesanController,
                    onSubmitted: _kirimPesan,
                    decoration: InputDecoration(
                      hintText: 'Tanya Rasa atau ketik pesananmu...',
                      hintStyle: const TextStyle(color: Color(0xFF7C7C7C)),
                      filled: true,
                      fillColor: const Color(0xFFF3E9B5),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 12,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  backgroundColor: const Color(0xFFE95322),
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.white, size: 20),
                    onPressed: () => _kirimPesan(_pesanController.text),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
