import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/styliq_widgets.dart';

/// Splash Screen (Figma: Splash Screen, node 30-2).
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          children: [
            const SizedBox(height: 12),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(child: ChipPill(label: 'HAUTE AI ATELIER')),
                LanguageToggle(compact: true),
              ],
            ),
            const SizedBox(height: 36),
            const Center(child: MonogramEmblem(diameter: 84, withSparkle: true)),
            const SizedBox(height: 28),
            Text('StyliQ',
                textAlign: TextAlign.center,
                style: AppTextStyles.displayLarge.copyWith(fontSize: 40, fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            const Text('INTELLIGENCE COUTURE',
                textAlign: TextAlign.center,
                style: TextStyle(fontFamily: AppTextStyles.sans, fontSize: 11, letterSpacing: 4, color: AppColors.bronze, fontWeight: FontWeight.w600)),
            const SizedBox(height: 20),
            Text('"Your Style. Your Rules."',
                textAlign: TextAlign.center,
                style: AppTextStyles.headlineSerif.copyWith(fontStyle: FontStyle.italic, fontWeight: FontWeight.w500)),
            const SizedBox(height: 12),
            const Text(
              'Curating timeless elegance calibrated uniquely to your silhouette, lifestyle, and aesthetic intuition.',
              textAlign: TextAlign.center,
              style: AppTextStyles.body,
            ),
            const SizedBox(height: 28),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _SplashCard(asset: 'assets/images/splash_cashmere.jpg', tag: 'CAPSULE AI', title: 'Edition 01', subtitle: 'Nordic Cashmere'),
                SizedBox(width: 16),
                _SplashCard(asset: 'assets/images/splash_silk.jpg', tag: 'CHROMA MOOD', title: 'Atelier Match', subtitle: 'Champagne Silk'),
              ],
            ),
            const SizedBox(height: 28),
            Row(
              children: [
                const Icon(Icons.circle, size: 6, color: AppColors.bronze),
                const SizedBox(width: 8),
                const Text('Synchronizing Style Vault', style: AppTextStyles.body),
                const Spacer(),
                Text('92%', style: AppTextStyles.label.copyWith(color: AppColors.bronze)),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: const LinearProgressIndicator(
                value: 0.92, minHeight: 5,
                backgroundColor: AppColors.border,
                valueColor: AlwaysStoppedAnimation(AppColors.ink),
              ),
            ),
            const SizedBox(height: 24),
            PillButton(
              label: 'Explore The Atelier',
              showArrow: true,
              onPressed: () => Navigator.of(context).pushReplacementNamed('/welcome'),
            ),
            const SizedBox(height: 18),
            const Text('Crafted with precision for mindful wardrobes.',
                textAlign: TextAlign.center,
                style: TextStyle(fontFamily: AppTextStyles.sans, fontSize: 12, color: AppColors.grayText)),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _SplashCard extends StatelessWidget {
  const _SplashCard({required this.asset, required this.tag, required this.title, required this.subtitle});
  final String asset, tag, title, subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            ArchImage(asset: asset, width: 132, height: 150),
            Positioned(
              left: 8, bottom: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: AppColors.ink, borderRadius: BorderRadius.circular(12)),
                child: Text(tag, style: AppTextStyles.caps.copyWith(color: AppColors.white, fontSize: 8)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(title, style: AppTextStyles.caps.copyWith(color: AppColors.grayText, fontSize: 9)),
        Text(subtitle, style: AppTextStyles.headlineSerif.copyWith(fontSize: 16)),
      ],
    );
  }
}
