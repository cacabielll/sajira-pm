import 'package:flutter/material.dart';
import 'package:sajira/widget/dashboard_sections.dart';

import '../theme/app_theme.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const DashboardHeader(),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 32),
              decoration: const BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  StreakTrackerRow(),
                  SizedBox(height: 22),
                  PembelianTerakhirSection(),
                  SizedBox(height: 20),
                  BannerJiraCard(),
                  SizedBox(height: 22),
                  RekomendasiGridSection(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
