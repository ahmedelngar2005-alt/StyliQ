import 'package:flutter/material.dart';
import 'package:styliq/core/theme/app_colors.dart';
import 'package:styliq/core/theme/app_text_styles.dart';
import 'package:styliq/core/widgets/styliq_widgets.dart';
import 'package:styliq/features/home/screens/home_screen.dart';
import 'package:styliq/features/stylist/screens/ai_stylist_screen.dart';
import 'package:styliq/features/wardrobe/screens/my_wardrobe_screen.dart';

class EmptyFavoritesScreen extends StatelessWidget {
  const EmptyFavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ivory,
      bottomNavigationBar: const StyliQBottomNav(active: StyliQTab.saved),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          children: [
            Row(
              children: [
                const BackCircle(icon: Icons.close),
                const Expanded(child: Center(child: Text('Saved', style: AppTextStyles.bodyStrong))),
                const LanguageToggle(compact: true),
                const SizedBox(width: 8),
                const AvatarButton(radius: 16),
              ],
            ),
            const SizedBox(height: 18),
            Row(children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(children: [
                    const Icon(Icons.search, size: 18, color: AppColors.grayText),
                    const SizedBox(width: 8),
                    Text('Search saved archives or silhouettes…',
                        style: AppTextStyles.body.copyWith(fontSize: 12, color: AppColors.hint)),
                  ]),
                ),
              ),
              const SizedBox(width: 10),
              Container(
                width: 44, height: 44,
                decoration: BoxDecoration(
                  color: AppColors.cream, shape: BoxShape.circle,
                  border: Border.all(color: AppColors.border),
                ),
                child: const Icon(Icons.tune, size: 18, color: AppColors.ink),
              ),
            ]),
            const SizedBox(height: 24),
            const Align(alignment: Alignment.centerRight, child: BackCircle(dark: true)),
            const SizedBox(height: 10),
            Center(
              child: Container(
                width: 110, height: 110,
                decoration: BoxDecoration(
                  shape: BoxShape.circle, color: AppColors.cream,
                  border: Border.all(color: AppColors.border),
                ),
                child: const Center(child: Icon(Icons.dry_cleaning, size: 44, color: AppColors.bronze)),
              ),
            ),
            const SizedBox(height: 18),
            const Center(child: ChipPill(label: 'NO SAVED FORMULAS YET', icon: Icons.hourglass_empty)),
            const SizedBox(height: 14),
            const Text('Your Lookbook Awaits Curation', style: AppTextStyles.displayMedium, textAlign: TextAlign.center),
            const SizedBox(height: 10),
            const Text(
              'You have not archived any outfit formulas yet. Explore daily suggestions in AI Stylist or pair pieces from your digital wardrobe to craft your signature capsule.',
              style: AppTextStyles.body, textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            PillButton(label: 'Generate First Outfit with AI', leading: const Icon(Icons.auto_awesome, size: 18, color: AppColors.white), onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AiStylistScreen()));
            }),
            const SizedBox(height: 12),
            PillButton(label: 'Browse Curated Capsules', variant: PillVariant.white, leading: const Icon(Icons.menu_book_outlined, size: 18, color: AppColors.ink), onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const MyWardrobeScreen()));
            }),
            const SizedBox(height: 24),
            Row(children: [
              Text('TRENDING ATELIER PAIRINGS', style: AppTextStyles.caps),
              const Spacer(),
              const Icon(Icons.bolt, size: 13, color: AppColors.bronze),
              const SizedBox(width: 4),
              Text('Live Curation', style: AppTextStyles.caps.copyWith(fontSize: 10)),
            ]),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const MyWardrobeScreen())),
              child: const _PairingRow(icon: Icons.checkroom, title: 'Cashmere & Pleated', sub: 'Equestrian Neutral • Autumn', tag: '98% Match'),
            ),
            const SizedBox(height: 10),
            GestureDetector(
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const MyWardrobeScreen())),
              child: const _PairingRow(icon: Icons.dry_cleaning, title: 'Tailored Trench & Loafers', sub: 'Milanese Minimalism • Smart Casual', tag: 'Trending'),
            ),
          ],
        ),
      ),
    );
  }
}

class _PairingRow extends StatelessWidget {
  const _PairingRow({required this.icon, required this.title, required this.sub, required this.tag});
  final IconData icon;
  final String title;
  final String sub;
  final String tag;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(children: [
        Container(
          width: 40, height: 40,
          decoration: const BoxDecoration(color: AppColors.cream, shape: BoxShape.circle),
          child: Icon(icon, size: 19, color: AppColors.bronze),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: AppTextStyles.bodyStrong, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 2),
            Text(sub, style: AppTextStyles.body.copyWith(fontSize: 11), overflow: TextOverflow.ellipsis),
          ]),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(color: AppColors.camelLight, borderRadius: BorderRadius.circular(12)),
          child: Text(tag, style: AppTextStyles.caps.copyWith(fontSize: 9)),
        ),
        const SizedBox(width: 4),
        const Icon(Icons.chevron_right, size: 18, color: AppColors.grayText),
      ]),
    );
  }
}
