import 'package:flutter/material.dart';
import 'package:styliq/core/theme/app_colors.dart';
import 'package:styliq/core/theme/app_text_styles.dart';
import 'package:styliq/core/widgets/styliq_widgets.dart';
import 'package:styliq/features/stylist/screens/ai_stylist_screen.dart';
import 'package:styliq/features/stylist/screens/outfit_preferences_screen.dart';

class ChooseOccasionScreen extends StatefulWidget {
  const ChooseOccasionScreen({super.key});

  @override
  State<ChooseOccasionScreen> createState() => _ChooseOccasionScreenState();
}

class _ChooseOccasionScreenState extends State<ChooseOccasionScreen> {
  int _selected = 0;

  static const _cards = [
    (Icons.work_outline, 'Work & Executive', 'Tailored, authoritative, chic boardroom poise.', 'WOOL & SILK', true),
    (Icons.school_outlined, 'University & Campus', 'Smart casual, effortless collegiate comfort.', 'COTTON KNIT', false),
    (Icons.badge_outlined, 'Job Interview', 'Polished, confident, impeccably structured.', 'SHARP LAPELS', false),
    (Icons.local_cafe_outlined, 'Casual Outing', 'Relaxed refinement, café terraces & weekend.', 'LINEN & DENIM', false),
    (Icons.favorite_border, 'Romantic Date', 'Elevated elegance, subtle silk slip allure.', 'CHAMPAGNE SATIN', false),
    (Icons.nightlife_outlined, 'Party & Soirée', 'Statement silhouettes, modern evening glam.', 'HIGH SHEEN', false),
    (Icons.flight_takeoff, 'Travel & Transit', 'Wrinkle-resistant luxury, layered jetset travel.', 'MERINO WOOL', false),
    (Icons.fitness_center, 'Athletic & Club', 'Performance luxury, ergonomic studio polish.', 'TECHNICAL KNIT', false),
    (Icons.museum_outlined, 'Special Cultural Event', 'Art gallery private viewings, symposiums & theater.', 'SILK JACQUARD', false),
    (Icons.diamond_outlined, 'Black Tie Gala', 'Black tie, couture-level evening tailoring.', 'VELVET & SATIN', false),
    (Icons.candlestick_chart_outlined, 'Intimate Soirée', 'Intimate soirée, refined candlelit elegance.', 'SILK CHIFFON', false),
  ];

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
                const Expanded(child: Center(child: Text('Choose Occasion', style: AppTextStyles.bodyStrong))),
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
              Text('STEP 1 OF 4 • EVENT & CONTEXT', style: AppTextStyles.caps.copyWith(fontSize: 9)),
              const Spacer(),
              const ChipPill(label: 'Contextual AI'),
            ]),
            const SizedBox(height: 12),
            const Text('What is your sartorial destination today?', style: AppTextStyles.displayMedium),
            const SizedBox(height: 6),
            const Text('Curating silhouettes calibrated to your ambiance, posture, and daylight.', style: AppTextStyles.body),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(children: [
                const ArchImage(asset: 'assets/images/onboarding_stylist.jpg', width: 52, height: 64, circular: true),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [
                      const Icon(Icons.auto_awesome, size: 11, color: AppColors.bronze),
                      const SizedBox(width: 4),
                      Text('ATELIER MOODBOARD', style: AppTextStyles.caps.copyWith(fontSize: 9)),
                    ]),
                    const SizedBox(height: 3),
                    const Text('Warm Minimalism FW25', style: AppTextStyles.bodyStrong),
                    const SizedBox(height: 2),
                    Text('Elegance in tailored texture & cashmere repose', style: AppTextStyles.body.copyWith(fontSize: 11)),
                  ]),
                ),
              ]),
            ),
            const SizedBox(height: 18),
            Row(children: [
              Text('ATMOSPHERIC ARCHETYPES', style: AppTextStyles.caps),
              const Spacer(),
              Text('1 Selected', style: AppTextStyles.caps.copyWith(fontSize: 9, color: AppColors.grayText)),
            ]),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.98,
              children: [
                for (var i = 0; i < _cards.length; i++)
                  GestureDetector(
                    onTap: () => setState(() => _selected = i),
                    child: _OccasionCard(icon: _cards[i].$1, title: _cards[i].$2, desc: _cards[i].$3, tag: _cards[i].$4, selected: i == _selected),
                  ),
              ],
            ),
            const SizedBox(height: 20),
            PillButton(label: 'Continue to Preferences', showArrow: true, onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const OutfitPreferencesScreen()));
            }),
            const SizedBox(height: 14),
            Center(child: GestureDetector(
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AiStylistScreen())),
              child: Text('Skip Context for now', style: AppTextStyles.link.copyWith(decoration: TextDecoration.none, color: AppColors.grayText)),
            )),
          ],
        ),
      ),
    );
  }
}

class _OccasionCard extends StatelessWidget {
  const _OccasionCard({required this.icon, required this.title, required this.desc, required this.tag, required this.selected});
  final IconData icon;
  final String title;
  final String desc;
  final String tag;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: selected ? AppColors.ink : AppColors.border, width: selected ? 1.4 : 1),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(
            width: 34, height: 34,
            decoration: const BoxDecoration(color: AppColors.cream, shape: BoxShape.circle),
            child: Icon(icon, size: 16, color: AppColors.bronze),
          ),
          const Spacer(),
          if (selected) const Icon(Icons.check_circle, size: 17, color: AppColors.ink),
        ]),
        const SizedBox(height: 8),
        Text(title, style: AppTextStyles.bodyStrong.copyWith(fontSize: 13)),
        const SizedBox(height: 3),
        Expanded(child: Text(desc, style: AppTextStyles.body.copyWith(fontSize: 10.5))),
        const SizedBox(height: 6),
        Row(children: [
          const Icon(Icons.link, size: 10, color: AppColors.bronze),
          const SizedBox(width: 4),
          Text(tag, style: AppTextStyles.caps.copyWith(fontSize: 8)),
        ]),
      ]),
    );
  }
}
