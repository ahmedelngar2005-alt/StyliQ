import 'package:flutter/material.dart';
import 'package:styliq/core/theme/app_colors.dart';
import 'package:styliq/core/theme/app_text_styles.dart';
import 'package:styliq/core/widgets/styliq_widgets.dart';
import 'package:styliq/features/stylist/screens/ai_stylist_screen.dart';

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ivory,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          children: [
            Row(
              children: [
                const BackCircle(),
                const Expanded(child: Center(child: Text('Weather', style: AppTextStyles.bodyStrong))),
                const LanguageToggle(compact: true),
                const SizedBox(width: 8),
                Container(
                  width: 42, height: 42,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.cream, border: Border.all(color: AppColors.border)),
                  child: const Icon(Icons.phone_iphone, size: 18, color: AppColors.ink),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(children: [
              Text('STEP 3 OF 4 • CLIMATE CONTEXT', style: AppTextStyles.caps.copyWith(fontSize: 9)),
              const Spacer(),
              const ChipPill(label: 'Live Telemetry', icon: Icons.sensors),
            ]),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  const Icon(Icons.near_me_outlined, size: 12, color: AppColors.bronze),
                  const SizedBox(width: 6),
                  Text('CURRENT LOCATION', style: AppTextStyles.caps.copyWith(fontSize: 9)),
                  const Spacer(),
                  const Icon(Icons.refresh, size: 15, color: AppColors.bronze),
                ]),
                const SizedBox(height: 6),
                const Text('Paris, 8th Arrondissement', style: AppTextStyles.headlineSerif),
                const SizedBox(height: 10),
                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('18°C', style: AppTextStyles.displayLarge.copyWith(fontSize: 44)),
                      const SizedBox(height: 2),
                      Text('Feels like 17°C • Mild Autumn Drift', style: AppTextStyles.body.copyWith(fontSize: 11)),
                    ]),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                    decoration: BoxDecoration(color: AppColors.cream, borderRadius: BorderRadius.circular(16)),
                    child: Column(children: [
                      const Icon(Icons.cloud_outlined, size: 20, color: AppColors.bronze),
                      const SizedBox(height: 3),
                      Text('Partly Cloudy', style: AppTextStyles.caps.copyWith(fontSize: 8)),
                    ]),
                  ),
                ]),
                const SizedBox(height: 12),
                Row(children: [
                  Expanded(child: _metric(Icons.umbrella_outlined, 'RAIN RISK', '15% • Negligible')),
                  const SizedBox(width: 10),
                  Expanded(child: _metric(Icons.air, 'AIR CURRENT', '12 km/h WN')),
                ]),
                const SizedBox(height: 10),
                Row(children: [
                  Expanded(child: Text('Humidity: 58% • Air Quality: Pristine', style: AppTextStyles.body.copyWith(fontSize: 11))),
                  Text('Change Location ›', style: AppTextStyles.label.copyWith(fontSize: 11, color: AppColors.bronze)),
                ]),
              ]),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.cream,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  const Icon(Icons.auto_awesome, size: 12, color: AppColors.bronze),
                  const SizedBox(width: 6),
                  Text('ATELIER LAYERING MATRIX', style: AppTextStyles.caps.copyWith(fontSize: 9)),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(color: AppColors.camelLight, borderRadius: BorderRadius.circular(10)),
                    child: Text('BALANCED THERMAL', style: AppTextStyles.caps.copyWith(fontSize: 8)),
                  ),
                ]),
                const SizedBox(height: 10),
                const Text('Mid-weight Wool Coat + Silk Base Layer + Structured Trousers', style: AppTextStyles.headlineSerif),
                const SizedBox(height: 8),
                const Text(
                  'No heavy water resistance required for diurnal movement. Evening temperates gently settle towards 12°C in the 8th Arrondissement — a tailored double-faced cashmere or camel overcoat provides optimal thermal poise.',
                  style: AppTextStyles.body,
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(16)),
                  child: Row(children: [
                    const ArchImage(asset: 'assets/images/wardrobe_coat.jpg', width: 46, height: 56, circular: true),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('FABRIC STRATEGY', style: AppTextStyles.caps.copyWith(fontSize: 8)),
                        const SizedBox(height: 2),
                        const Text('Breathable Insulation', style: AppTextStyles.bodyStrong),
                        const SizedBox(height: 2),
                        Text('Prioritizing natural fibers for micro-climate regulation indoors and out.',
                            style: AppTextStyles.body.copyWith(fontSize: 11)),
                      ]),
                    ),
                  ]),
                ),
              ]),
            ),
            const SizedBox(height: 16),
            Row(children: [
              Text('Curation Requirements', style: AppTextStyles.bodyStrong.copyWith(fontSize: 16)),
              const Spacer(),
              Text('3 Adaptive Layers', style: AppTextStyles.caps.copyWith(fontSize: 9, color: AppColors.grayText)),
            ]),
            const SizedBox(height: 10),
            const _ReqRow(icon: Icons.checkroom, title: 'Outer Shell', badge: 'CRUCIAL', sub: 'Tailored Overcoat or Wool Trench'),
            const SizedBox(height: 8),
            const _ReqRow(icon: Icons.dry_cleaning, title: 'Base & Core', badge: 'THERMAL OPT', sub: 'Silk Blouse or Light Cashmere Knit'),
            const SizedBox(height: 8),
            const _ReqRow(icon: Icons.hiking, title: 'Footwear', badge: 'DRY PAVEMENT', sub: 'Burnished Loafers or Ankle Leather Boots'),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(children: [
                const Expanded(child: Text('Apply Atmospheric Filter', style: AppTextStyles.bodyStrong)),
                Switch(value: true, onChanged: (_) {}, activeThumbColor: AppColors.ink),
              ]),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: AppColors.cream, borderRadius: BorderRadius.circular(18)),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Icon(Icons.format_quote, size: 18, color: AppColors.bronze),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const Text('Stylist Note', style: AppTextStyles.bodyStrong),
                    const SizedBox(height: 4),
                    Text('Evening settles towards 12°C; the double-faced camel overcoat preserves line and warmth without bulk.',
                        style: AppTextStyles.body.copyWith(fontSize: 12)),
                  ]),
                ),
              ]),
            ),
            const SizedBox(height: 18),
            PillButton(label: 'Apply Weather & Select Items', showArrow: true, onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AiStylistScreen()));
            }),
            const SizedBox(height: 14),
            Center(child: GestureDetector(
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AiStylistScreen())),
              child: Text('Skip Weather Constraint', style: AppTextStyles.link.copyWith(decoration: TextDecoration.none, color: AppColors.grayText)),
            )),
          ],
        ),
      ),
    );
  }

  Widget _metric(IconData icon, String label, String value) => Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: AppColors.cream, borderRadius: BorderRadius.circular(16)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(icon, size: 13, color: AppColors.bronze),
            const SizedBox(width: 5),
            Text(label, style: AppTextStyles.caps.copyWith(fontSize: 8)),
          ]),
          const SizedBox(height: 5),
          Text(value, style: AppTextStyles.bodyStrong.copyWith(fontSize: 13)),
        ]),
      );
}

class _ReqRow extends StatelessWidget {
  const _ReqRow({required this.icon, required this.title, required this.badge, required this.sub});
  final IconData icon;
  final String title;
  final String badge;
  final String sub;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(children: [
          Container(
            width: 36, height: 36,
            decoration: const BoxDecoration(color: AppColors.cream, shape: BoxShape.circle),
            child: Icon(icon, size: 17, color: AppColors.bronze),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Text(title, style: AppTextStyles.bodyStrong.copyWith(fontSize: 13)),
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                  decoration: BoxDecoration(color: AppColors.camelLight, borderRadius: BorderRadius.circular(9)),
                  child: Text(badge, style: AppTextStyles.caps.copyWith(fontSize: 8)),
                ),
              ]),
              const SizedBox(height: 2),
              Text(sub, style: AppTextStyles.body.copyWith(fontSize: 11)),
            ]),
          ),
          const Icon(Icons.check_circle, size: 18, color: AppColors.bronze),
        ]),
      );
}
