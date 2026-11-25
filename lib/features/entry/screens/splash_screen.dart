import 'package:flutter/material.dart';
import '../../../core/locale/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/styliq_widgets.dart';

/// Splash Screen (Figma: Splash Screen, node 30-2).
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          children: [
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: ChipPill(
                    label: l10n.tr('HAUTE AI ATELIER', 'أتيليه الذكاء الرفيع'),
                  ),
                ),
                const LanguageToggle(compact: true),
              ],
            ),
            const SizedBox(height: 36),
            const Center(child: MonogramEmblem(diameter: 84, withSparkle: true)),
            const SizedBox(height: 28),
            Text('StyliQ',
                textAlign: TextAlign.center,
                style: AppTextStyles.displayLarge.copyWith(fontSize: 40, fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Text(
              l10n.tr('INTELLIGENCE COUTURE', 'أناقة ذكية مُصمَّمة لك'),
              textAlign: TextAlign.center,
              style: l10n.style(
                const TextStyle(
                  fontFamily: AppTextStyles.sans,
                  fontSize: 11,
                  letterSpacing: 4,
                  color: AppColors.bronze,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              l10n.tr('"Your Style. Your Rules."', '«أسلوبكِ. قواعدكِ.»'),
              textAlign: TextAlign.center,
              style: l10n.style(AppTextStyles.headlineSerif.copyWith(
                  fontStyle: FontStyle.italic, fontWeight: FontWeight.w500)),
            ),
            const SizedBox(height: 12),
            Text(
              l10n.tr(
                'Curating timeless elegance calibrated uniquely to your silhouette, lifestyle, and aesthetic intuition.',
                'تنسيق أناقة خالدة مُعايرة بدقة لتناسب قوامك ونمط حياتك وحدسك الجمالي.',
              ),
              textAlign: TextAlign.center,
              style: l10n.style(AppTextStyles.body),
            ),
            const SizedBox(height: 28),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _SplashCard(
                  asset: 'assets/images/splash_cashmere.jpg',
                  tag: l10n.tr('CAPSULE AI', 'كبسولة ذكية'),
                  title: l10n.tr('Edition 01', 'الإصدار ٠١'),
                  subtitle: l10n.tr('Nordic Cashmere', 'كشمير نورديك'),
                ),
                const SizedBox(width: 16),
                _SplashCard(
                  asset: 'assets/images/splash_silk.jpg',
                  tag: l10n.tr('CHROMA MOOD', 'تناغم الألوان'),
                  title: l10n.tr('Atelier Match', 'تطابق الأتيليه'),
                  subtitle: l10n.tr('Champagne Silk', 'حرير شامبين'),
                ),
              ],
            ),
            const SizedBox(height: 28),
            Row(
              children: [
                const Icon(Icons.circle, size: 6, color: AppColors.bronze),
                const SizedBox(width: 8),
                Text(
                  l10n.tr('Synchronizing Style Vault', 'جارٍ مزامنة خزانة الأناقة'),
                  style: l10n.style(AppTextStyles.body),
                ),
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
              label: l10n.tr('Explore The Atelier', 'استكشف الأتيليه'),
              showArrow: true,
              onPressed: () => Navigator.of(context).pushReplacementNamed('/welcome'),
            ),
            const SizedBox(height: 18),
            Text(
              l10n.tr(
                'Crafted with precision for mindful wardrobes.',
                'صُمِّم بدقة لخزانة ملابس واعية.',
              ),
              textAlign: TextAlign.center,
              style: l10n.style(const TextStyle(
                  fontFamily: AppTextStyles.sans, fontSize: 12, color: AppColors.grayText)),
            ),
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
    final l10n = AppL10n.of(context);
    return Column(
      children: [
        Stack(
          children: [
            ArchImage(asset: asset, width: 132, height: 150),
            PositionedDirectional(
              start: 8, bottom: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: AppColors.ink, borderRadius: BorderRadius.circular(12)),
                child: Text(tag, style: l10n.caps.copyWith(color: AppColors.white, fontSize: 8)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(title, style: l10n.caps.copyWith(color: AppColors.grayText, fontSize: 9)),
        Text(subtitle, style: l10n.style(AppTextStyles.headlineSerif.copyWith(fontSize: 16))),
      ],
    );
  }
}
