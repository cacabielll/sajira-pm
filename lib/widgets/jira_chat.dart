import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

// Fungsi pemanggil modal chat dari halaman mana saja
void bukaChatJira(BuildContext context, [String pesanAwal = '']) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => JiraChatSheet(pesanAwal: pesanAwal),
  );
}

class JiraChatSheet extends StatefulWidget {
  final String pesanAwal;
  const JiraChatSheet({super.key, this.pesanAwal = ''});

  @override
  State<JiraChatSheet> createState() => _JiraChatSheetState();
}

class _JiraChatSheetState extends State<JiraChatSheet> {
  final TextEditingController _chatController = TextEditingController();
  final List _riwayatChat = [];

  @override
  void initState() {
    super.initState();
    _riwayatChat.add({
      'isUser': false,
      'teks': 'Halo, mau pesan makanan apa hari ini?',
      'rekomendasi': null,
    });

    if (widget.pesanAwal.trim().isNotEmpty) {
      _riwayatChat.add({
        'isUser': true,
        'teks': widget.pesanAwal.trim(),
        'rekomendasi': null,
      });
      _riwayatChat.add({
        'isUser': false,
        'teks': 'Ini pilihan menu yang pas buat kamu pesan sekarang:',
        'rekomendasi': {
          'nama': 'Mie Goreng Spesial',
          'kantin': 'Kantin Bu Siti • Blok A',
          'harga': 'Rp10.000',
        },
      });
    }
  }

  void _kirimPesan(String teks) {
    final isi = teks.trim();
    if (isi.isEmpty) return;

    setState(() {
      _riwayatChat.add({'isUser': true, 'teks': isi, 'rekomendasi': null});

      if (isi.toLowerCase().contains('status')) {
        _riwayatChat.add({
          'isUser': false,
          'teks': 'Pesanan #SJR-104 (Nasi Ayam Geprek) sedang disiapkan kantin. Estimasi siap pukul 12:15 WIB.',
          'rekomendasi': null,
        });
      } else {
        _riwayatChat.add({
          'isUser': false,
          'teks': 'Ini rekomendasi menu buatmu, siap ambil tanpa antre:',
          'rekomendasi': {
            'nama': 'Nasi Ayam Geprek + Es Teh',
            'kantin': 'Kantin Bu Siti • Blok A',
            'harga': 'Rp10.000',
          },
        });
      }
    });
    _chatController.clear();
  }

  @override
  void dispose() {
    _chatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.78,
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      decoration: const BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        children: [
          // Header Modal
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: const BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
            ),
            child: Row(
              children: [
                ClipOval(
                  child: Image.asset(
                    'assets/images/maskot_rasa.png',
                    width: 38,
                    height: 38,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const CircleAvatar(
                      radius: 19,
                      backgroundColor: AppColors.secondary,
                      child: Icon(
                        Icons.smart_toy,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Asisten Pre-Order Jira',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),
                      Text(
                        'Tanya rekomendasi atau pesan langsung',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close, color: Colors.white),
                ),
              ],
            ),
          ),

          // Daftar Gelembung Chat
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _riwayatChat.length,
              itemBuilder: (context, index) {
                final pesan = _riwayatChat[index];
                final bool isUser = pesan['isUser'] as bool;
                final menu = pesan['rekomendasi'] as Map?;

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
                      color: isUser ? AppColors.primary : Colors.white,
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
                            fontSize: 14,
                            color: isUser
                                ? Colors.white
                                : AppColors.textPrimary,
                          ),
                        ),
                        if (menu != null) ...[
                          const SizedBox(height: 10),
                          _kartuMenuChat(context, menu),
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Kotak Ketik Pesan
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _chatController,
                    onSubmitted: _kirimPesan,
                    decoration: InputDecoration(
                      hintText: 'Ketik pesananmu di sini...',
                      filled: true,
                      fillColor: AppColors.inputField,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  backgroundColor: AppColors.primary,
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.white, size: 18),
                    onPressed: () => _kirimPesan(_chatController.text),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _kartuMenuChat(BuildContext context, Map menu) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.secondary, width: 1.2),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  menu['nama'].toString(),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  '${menu['kantin']} • ${menu['harga']}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {
              final messenger = ScaffoldMessenger.of(context);
              Navigator.pop(context);
              messenger.showSnackBar(
                SnackBar(
                  content: Text('${menu['nama']} ditambahkan ke keranjang!'),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              minimumSize: Size.zero,
            ),
            child: const Text('+ Pesan', style: TextStyle(fontSize: 12)),
          ),
        ],
      ),
    );
  }
}
