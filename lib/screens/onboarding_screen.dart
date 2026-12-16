import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'welcome_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _halamanAktif = 0;

final List _dataOnboarding = [    {
      'ikonUtama': Icons.restaurant,
      'ikonSamping1': Icons.ramen_dining_outlined,
      'ikonSamping2': Icons.local_drink_outlined,
      'ikonLayar': Icons.fastfood_outlined,
      'judul': 'Pesan Tanpa Antre',
      'deskripsi': 'Pilih menu dari kantin kampus langsung dari handphone',
    },
    {
      'ikonUtama': Icons.room_service_outlined,
      'ikonSamping1': Icons.notifications_active_outlined,
      'ikonSamping2': Icons.takeout_dining_outlined,
      'ikonLayar': Icons.check_circle,
      'judul': 'Ambil Saat Siap',
      'deskripsi':
          'Pantau status pesanan secara real-time lalu ambil di kantin',
    },
    {
      'ikonUtama': Icons.local_fire_department_outlined,
      'ikonSamping1': Icons.local_fire_department,
      'ikonSamping2': Icons.card_giftcard,
      'ikonLayar': Icons.workspace_premium,
      'judul': 'Kumpulkan Streak',
      'deskripsi': 'Setiap pesanan menambah streak yang bisa ditukar hadiah',
    },
  ];

  void _keHalamanWelcome() {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (context, animation, secondaryAnimation) =>
            const WelcomeScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut,
            ),
            child: child,
          );
        },
      ),
    );
  }

  void _tombolLanjut() {
    if (_halamanAktif < _dataOnboarding.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOutCubic,
      );
    } else {
      _keHalamanWelcome();
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final itemAktif = _dataOnboarding[_halamanAktif];

    return Scaffold(
      backgroundColor: AppColors.secondary,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Tombol "Lewati >" di pojok kanan atas
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(top: 8, right: 16),
                child: TextButton(
                  onPressed: _keHalamanWelcome,
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Lewati',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(
                        Icons.arrow_circle_right_outlined,
                        color: AppColors.primary,
                        size: 18,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Bagian Atas: Slider Ilustrasi (Hanya ilustrasi yang bergeser halus)
            Expanded(
              flex: 5,
              child: PageView.builder(
                controller: _pageController,
                itemCount: _dataOnboarding.length,
                onPageChanged: (index) {
                  setState(() {
                    _halamanAktif = index;
                  });
                },
                itemBuilder: (context, index) {
                  final item = _dataOnboarding[index];
                  return Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          radius: 26,
                          backgroundColor: Colors.white.withValues(alpha: 0.85),
                          child: Icon(
                            item['ikonSamping1'] as IconData,
                            color: AppColors.primary,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Container(
                          width: 120,
                          height: 190,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(
                              color: AppColors.textPrimary,
                              width: 2.5,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                item['ikonLayar'] as IconData,
                                size: 52,
                                color: index == 1
                                    ? const Color(0xFF1F6E5C)
                                    : AppColors.primary,
                              ),
                              const SizedBox(height: 12),
                              Container(
                                width: 64,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: AppColors.textPrimary,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Container(
                                width: 44,
                                height: 6,
                                decoration: BoxDecoration(
                                  color: AppColors.textSecondary,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              const SizedBox(height: 16),
                              Container(
                                width: 60,
                                height: 18,
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        CircleAvatar(
                          radius: 26,
                          backgroundColor: Colors.white.withValues(alpha: 0.85),
                          child: Icon(
                            item['ikonSamping2'] as IconData,
                            color: AppColors.primary,
                            size: 28,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Bagian Bawah: Panel Putih Tetap (Diam) dengan Transisi Teks Halus
            Expanded(
              flex: 4,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(32, 28, 32, 24),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(28),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Animasi Fade + Slide vertikal halus pada ikon, judul, & deskripsi
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 320),
                      switchInCurve: Curves.easeOutCubic,
                      switchOutCurve: Curves.easeInCubic,
                      transitionBuilder: (child, animation) {
                        final slideAnim = Tween<Offset>(
                          begin: const Offset(0.0, 0.08),
                          end: Offset.zero,
                        ).animate(animation);

                        return FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: slideAnim,
                            child: child,
                          ),
                        );
                      },
                      child: Column(
                        key: ValueKey<int>(_halamanAktif),
                        children: [
                          Icon(
                            itemAktif['ikonUtama'] as IconData,
                            size: 46,
                            color: AppColors.primary,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            itemAktif['judul'] as String,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            itemAktif['deskripsi'] as String,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.textPrimary,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Indikator Titik Animasi & Tombol Lanjut yang Tetap Stabil
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            _dataOnboarding.length,
                            (dotIndex) => AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeOutCubic,
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              width: _halamanAktif == dotIndex ? 20 : 8,
                              height: 6,
                              decoration: BoxDecoration(
                                color: _halamanAktif == dotIndex
                                    ? AppColors.primary
                                    : AppColors.accentPeach,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: 170,
                          height: 44,
                          child: ElevatedButton(
                            onPressed: _tombolLanjut,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              padding: EdgeInsets.zero,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: const Text(
                              'Lanjut',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}