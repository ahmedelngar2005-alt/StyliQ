import 'package:flutter/material.dart';
import 'package:styliq/core/theme/app_colors.dart';
import 'package:styliq/core/theme/app_text_styles.dart';
import 'package:styliq/core/widgets/styliq_widgets.dart';
import 'package:styliq/features/home/screens/home_screen.dart';
import 'package:styliq/features/stylist/screens/choose_occasion_screen.dart';

class AiStylistScreen extends StatelessWidget {
  const AiStylistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ivory,
      bottomNavigationBar: const StyliQBottomNav(active: StyliQTab.stylist),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          children: [
            const Row(children: [
              _LogoMark(),
              SizedBox(width: 10),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('StyliQ', style: AppTextStyles.bodyStrong),
                Text('ATELIER DIGITAL', style: TextStyle(fontFamily: 'Manrope', fontSize: 8, letterSpacing: 2, color: AppColors.grayText)),
              ]),
              Spacer(),
              LanguageToggle(compact: true),
              SizedBox(width: 8),
              CircleAvatar(radius: 16, backgroundImage: AssetImage('assets/images/avatar.jpg')),
            ]),
            const SizedBox(height: 18),
            const ChipPill(label: 'ATELIER AI STYLIST'),
            const SizedBox(height: 12),
            const Text('Good morning, Alex', style: AppTextStyles.displayMedium),
            const SizedBox(height: 6),
            RichText(
              text: TextSpan(style: AppTextStyles.body, children: [
                const TextSpan(text: 'Your curated wardrobe has '),
                TextSpan(text: '148 items', style: AppTextStyles.bodyStrong.copyWith(color: AppColors.body)),
                const TextSpan(text: ' cataloged & ready for algorithmic synergy.'),
              ]),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Container(
                    width: 36, height: 36,
                    decoration: const BoxDecoration(color: AppColors.camelLight, shape: BoxShape.circle),
                    child: const Icon(Icons.wb_sunny_outlined, size: 18, color: AppColors.bronze),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      const Text('Paris, 18°C • Mild Breeze', style: AppTextStyles.bodyStrong),
                      Text('Humidity 62% • Air Index 24 (Optimal)', style: AppTextStyles.body.copyWith(fontSize: 11)),
                    ]),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(color: AppColors.cream, borderRadius: BorderRadius.circular(14)),
                    child: Text('Autumn\nCore', textAlign: TextAlign.center, style: AppTextStyles.caps.copyWith(fontSize: 8)),
                  ),
                ]),
                const Divider(height: 22, color: AppColors.border),
                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Icon(Icons.auto_awesome, size: 14, color: AppColors.bronze),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Recommended: Lightweight virgin wool coats, mulberry silk foundations & breathable pleated drapery.',
                      style: AppTextStyles.body.copyWith(fontSize: 12),
                    ),
                  ),
                ]),
              ]),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(color: AppColors.inkSoft, borderRadius: BorderRadius.circular(24)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                    decoration: BoxDecoration(color: AppColors.white.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)),
                    child: Text('● 100% WARDROBE SYNCED', style: AppTextStyles.caps.copyWith(fontSize: 8, color: AppColors.camelLight)),
                  ),
                  const Spacer(),
                  Text('Formula Engine v3.4', style: AppTextStyles.body.copyWith(fontSize: 10, color: AppColors.camel)),
                ]),
                const SizedBox(height: 12),
                Text("Synthesize Today's Silhouette",
                    style: AppTextStyles.headlineSerif.copyWith(color: AppColors.white)),
                const SizedBox(height: 6),
                Text('Let the atelier orchestrate dynamic textures, chromatic balance, and micro-climate warmth.',
                    style: AppTextStyles.body.copyWith(fontSize: 12, color: AppColors.camel)),
                const SizedBox(height: 14),
                Row(children: [
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: Material(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(28),
                        child: InkWell(
                          onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ChooseOccasionScreen())),
                          borderRadius: BorderRadius.circular(28),
                          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                            const Icon(Icons.auto_awesome, size: 16, color: AppColors.ink),
                            const SizedBox(width: 8),
                            Text('Start Styling →', style: AppTextStyles.button.copyWith(color: AppColors.ink, fontSize: 14)),
                          ]),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    width: 50, height: 50,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.camel.withValues(alpha: 0.4)),
                    ),
                    child: const Icon(Icons.tune, size: 20, color: AppColors.camelLight),
                  ),
                ]),
              ]),
            ),
            const SizedBox(height: 18),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    const Icon(Icons.auto_awesome, size: 11, color: AppColors.bronze),
                    const SizedBox(width: 4),
                    Text('ATELIER MASTERPIECE', style: AppTextStyles.caps.copyWith(fontSize: 9)),
                  ]),
                  const SizedBox(height: 4),
                  const Text('Curated Suggestion of the Day', style: AppTextStyles.headlineSerif),
                ]),
              ),
              const Icon(Icons.format_quote, size: 22, color: AppColors.camel),
            ]),
            const SizedBox(height: 12),
            const Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(
                flex: 3,
                child: Stack(children: [
                  ArchImage(asset: 'assets/images/wardrobe_coat.jpg', height: 210, circular: true),
                  Positioned(
                    top: 10, left: 10,
                    child: _PhotoPill('98% Wardrobe Harmony'),
                  ),
                  Positioned(
                    bottom: 10, left: 10,
                    child: _PhotoPill('Cashmere Overcoat'),
                  ),
                ]),
              ),
              SizedBox(width: 10),
              Expanded(
                flex: 2,
                child: Column(children: [
                  ArchImage(asset: 'assets/images/wardrobe_blouse.jpg', height: 100, label: 'WHITE TEE', circular: true),
                  SizedBox(height: 10),
                  ArchImage(asset: 'assets/images/wardrobe_pants.jpg', height: 100, label: 'WOOL TROUSERS', circular: true),
                ]),
              ),
            ]),
            const SizedBox(height: 12),
            Text('SIGNATURE LOOK #08 • Casual Elegance', style: AppTextStyles.caps.copyWith(fontSize: 9)),
            const SizedBox(height: 6),
            const Text(
              'The structural drape of heavy camel cashmere elevates crisp ivory silk against deep charcoal wool.',
              style: AppTextStyles.body,
            ),
            const SizedBox(height: 12),
            const Wrap(spacing: 8, runSpacing: 8, children: [
              _SlotChip('OUTER', 'Max Mara'),
              _SlotChip('TOP', 'Totême'),
              _SlotChip('BOTTOM', 'The Row'),
              _SlotChip('BAG', 'Bottega'),
            ]),
            const SizedBox(height: 14),
            Row(children: [
              Expanded(
                child: SizedBox(
                  height: 50,
                  child: Material(
                    color: AppColors.ink,
                    borderRadius: BorderRadius.circular(28),
                    child: InkWell(
                      onTap: () {},
                      borderRadius: BorderRadius.circular(28),
                      child: const Center(child: Text('View Outfit Details ⇥', style: AppTextStyles.button)),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Container(
                height: 50,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(children: [
                  const Icon(Icons.swap_horiz, size: 16, color: AppColors.ink),
                  const SizedBox(width: 6),
                  Text('Swap Item', style: AppTextStyles.label.copyWith(fontSize: 12)),
                ]),
              ),
            ]),
            const SizedBox(height: 20),
            Row(children: [
              const Text('Styling Occasion', style: AppTextStyles.headlineSerif),
              const Spacer(),
              Text('5 Presets', style: AppTextStyles.caps.copyWith(fontSize: 9, color: AppColors.grayText)),
            ]),
            const SizedBox(height: 10),
            SizedBox(
              height: 42,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  _OccChip(Icons.work_outline, 'Work & Office', true),
                  _OccChip(Icons.nightlife_outlined, 'Dinner Gala', false),
                  _OccChip(Icons.local_cafe_outlined, 'Casual Chic', false),
                  _OccChip(Icons.terrain_outlined, 'Weekend Escape', false),
                  _OccChip(Icons.museum_outlined, 'Gallery Evening', false),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(children: [
              const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Recently Generated', style: AppTextStyles.headlineSerif),
                SizedBox(height: 2),
                Text('Archived algorithmic combinations', style: TextStyle(fontFamily: 'Manrope', fontSize: 11, color: AppColors.grayText)),
              ]),
              const Spacer(),
              Text('See All ›', style: AppTextStyles.label.copyWith(fontSize: 12, color: AppColors.bronze)),
            ]),
            const SizedBox(height: 12),
            const Row(children: [
              Expanded(child: _GeneratedCard(asset: 'assets/images/guest_drapes.jpg', pill: 'Worn 2d ago', caps: 'FORMAL FOCUS', title: 'Executive Tweed…', meta: '3 Pieces', fit: '94% Fit')),
              SizedBox(width: 10),
              Expanded(child: _GeneratedCard(asset: 'assets/images/onboarding_stylist.jpg', pill: 'Generated', caps: 'RELAXED LUXE', title: 'Autumn Silk & Knit…', meta: '4 Pieces', fit: '96% Fit')),
            ]),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: AppColors.cream, borderRadius: BorderRadius.circular(20)),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Container(
                  width: 36, height: 36,
                  decoration: const BoxDecoration(color: AppColors.camelLight, shape: BoxShape.circle),
                  child: const Icon(Icons.psychology_outlined, size: 18, color: AppColors.bronze),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const Text('Stylist Reflection', style: AppTextStyles.bodyStrong),
                    const SizedBox(height: 4),
                    Text(
                      "Alex, you have worn monochrome dark bases for 4 consecutive days. Today's formula introduces champagne silk and camel cashmere to bring warmth to Paris's overcast horizon.",
                      style: AppTextStyles.body.copyWith(fontSize: 12),
                    ),
                  ]),
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}

class _LogoMark extends StatelessWidget {
  const _LogoMark();
  @override
  Widget build(BuildContext context) => Container(
        width: 38, height: 38,
        decoration: const BoxDecoration(color: AppColors.ink, shape: BoxShape.circle),
        child: const Icon(Icons.auto_awesome, size: 18, color: AppColors.white),
      );
}

class _PhotoPill extends StatelessWidget {
  const _PhotoPill(this.label);
  final String label;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
        decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(12)),
        child: Text(label, style: AppTextStyles.caps.copyWith(fontSize: 8)),
      );
}

class _SlotChip extends StatelessWidget {
  const _SlotChip(this.slot, this.brand);
  final String slot;
  final String brand;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(slot, style: AppTextStyles.caps.copyWith(fontSize: 8, color: AppColors.grayText)),
          const SizedBox(height: 2),
          Text(brand, style: AppTextStyles.label.copyWith(fontSize: 12)),
        ]),
      );
}

class _OccChip extends StatelessWidget {
  const _OccChip(this.icon, this.label, this.selected);
  final IconData icon;
  final String label;
  final bool selected;
  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: selected ? AppColors.ink : AppColors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: selected ? AppColors.ink : AppColors.border),
        ),
        child: Row(children: [
          Icon(icon, size: 14, color: selected ? AppColors.white : AppColors.bronze),
          const SizedBox(width: 6),
          Text(label, style: AppTextStyles.label.copyWith(fontSize: 12, color: selected ? AppColors.white : AppColors.ink)),
        ]),
      );
}

class _GeneratedCard extends StatelessWidget {
  const _GeneratedCard({required this.asset, required this.pill, required this.caps, required this.title, required this.meta, required this.fit});
  final String asset;
  final String pill;
  final String caps;
  final String title;
  final String meta;
  final String fit;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Stack(children: [
          ArchImage(asset: asset, height: 150, circular: true),
          Positioned(
            top: 8, left: 8,
            child: _PhotoPill(pill),
          ),
        ]),
        Padding(
          padding: const EdgeInsets.all(11),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(caps, style: AppTextStyles.caps.copyWith(fontSize: 8)),
            const SizedBox(height: 3),
            Text(title, style: AppTextStyles.bodyStrong.copyWith(fontSize: 13), overflow: TextOverflow.ellipsis),
            const SizedBox(height: 5),
            Row(children: [
              Text(meta, style: AppTextStyles.body.copyWith(fontSize: 11)),
              const Spacer(),
              Text(fit, style: AppTextStyles.label.copyWith(fontSize: 11, color: AppColors.bronze)),
            ]),
          ]),
        ),
      ]),
    );
  }
}
