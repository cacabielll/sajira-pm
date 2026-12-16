import 'package:flutter/material.dart';
import 'package:sajira/widget/dashboard_sections.dart';

import '../theme/app_theme.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String _kataKunci = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. Terima teks ketikan Search dari Header
            DashboardHeader(
              onSearch: (nilai) => setState(() => _kataKunci = nilai),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 32),
              decoration: const BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const StreakTrackerRow(),
                  const SizedBox(height: 22),
                  const PembelianTerakhirSection(),
                  const SizedBox(height: 20),
                  const BannerJiraCard(),
                  const SizedBox(height: 22),
                  // 2. Kirim kata kunci ke Grid Rekomendasi
                  RekomendasiGridSection(kataKunci: _kataKunci),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
