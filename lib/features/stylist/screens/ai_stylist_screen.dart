import 'package:flutter/material.dart';
import 'package:styliq/core/locale/app_strings.dart';
import 'package:styliq/core/theme/app_colors.dart';
import 'package:styliq/core/theme/app_text_styles.dart';
import 'package:styliq/core/widgets/styliq_widgets.dart';
import 'package:styliq/features/home/screens/home_screen.dart';
import 'package:styliq/features/stylist/screens/choose_occasion_screen.dart';
import 'package:styliq/features/wardrobe/screens/clothing_details_screen.dart';

class AiStylistScreen extends StatelessWidget {
  const AiStylistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    return Scaffold(
      bottomNavigationBar: const StyliQBottomNav(active: StyliQTab.stylist),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          children: [
            Row(children: [
              const _LogoMark(),
              const SizedBox(width: 10),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('StyliQ', style: AppTextStyles.bodyStrong),
                Text(
                  l10n.tr('ATELIER DIGITAL', 'الأتيليه الرقمي'),
                  style: l10n.style(const TextStyle(fontFamily: 'Manrope', fontSize: 8, letterSpacing: 2, color: AppColors.grayText)),
                ),
              ]),
              const Spacer(),
              const LanguageToggle(compact: true),
              const SizedBox(width: 8),
              const AvatarButton(radius: 16),
            ]),
            const SizedBox(height: 18),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: ChipPill(label: l10n.tr('ATELIER AI STYLIST', 'منسّق الأتيليه الذكي')),
            ),
            const SizedBox(height: 12),
            Text(
              l10n.tr('Good morning, Alex', 'صباح الخير، أليكس'),
              style: l10n.style(AppTextStyles.displayMedium),
            ),
            const SizedBox(height: 6),
            RichText(
              text: TextSpan(style: l10n.style(AppTextStyles.body), children: [
                TextSpan(text: l10n.tr('Your curated wardrobe has ', 'تضم خزانتك المختارة ')),
                TextSpan(
                  text: l10n.tr('148 items', '١٤٨ قطعة'),
                  style: l10n.style(AppTextStyles.bodyStrong.copyWith(color: AppColors.body)),
                ),
                TextSpan(text: l10n.tr(' cataloged & ready for algorithmic synergy.', ' مفهرسة وجاهزة للتنسيق الذكي.')),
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
                      Text(
                        l10n.tr('Paris, 18°C • Mild Breeze', 'باريس، ١٨°م • نسيم لطيف'),
                        style: l10n.style(AppTextStyles.bodyStrong),
                      ),
                      Text(
                        l10n.tr('Humidity 62% • Air Index 24 (Optimal)', 'الرطوبة ٦٢٪ • مؤشر الهواء ٢٤ (مثالي)'),
                        style: l10n.style(AppTextStyles.body.copyWith(fontSize: 11)),
                      ),
                    ]),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(color: AppColors.cream, borderRadius: BorderRadius.circular(14)),
                    child: Text(
                      l10n.tr('Autumn\nCore', 'جوهر\nالخريف'),
                      textAlign: TextAlign.center,
                      style: l10n.caps.copyWith(fontSize: 8),
                    ),
                  ),
                ]),
                const Divider(height: 22, color: AppColors.border),
                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Icon(Icons.auto_awesome, size: 14, color: AppColors.bronze),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.tr(
                        'Recommended: Lightweight virgin wool coats, mulberry silk foundations & breathable pleated drapery.',
                        'الموصى به: معاطف صوف خفيفة، أساسيات حرير التوت وبناطيل بكسرات مريحة.',
                      ),
                      style: l10n.style(AppTextStyles.body.copyWith(fontSize: 12)),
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
                    child: Text(
                      l10n.tr('● 100% WARDROBE SYNCED', '● الخزانة متزامنة ١٠٠٪'),
                      style: l10n.caps.copyWith(fontSize: 8, color: AppColors.camelLight),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    l10n.tr('Formula Engine v3.4', 'محرك التنسيق v3.4'),
                    style: l10n.style(AppTextStyles.body.copyWith(fontSize: 10, color: AppColors.camel)),
                  ),
                ]),
                const SizedBox(height: 12),
                Text(
                  l10n.tr("Synthesize Today's Silhouette", 'ابتكر إطلالة اليوم'),
                  style: l10n.style(AppTextStyles.headlineSerif.copyWith(color: AppColors.white)),
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.tr(
                    'Let the atelier orchestrate dynamic textures, chromatic balance, and micro-climate warmth.',
                    'دع الأتيليه ينسّق الخامات المتناغمة والتوازن اللوني والدفء الملائم للطقس.',
                  ),
                  style: l10n.style(AppTextStyles.body.copyWith(fontSize: 12, color: AppColors.camel)),
                ),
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
                            Text(
                              l10n.tr('Start Styling →', 'ابدأ التنسيق ←'),
                              style: l10n.style(AppTextStyles.button.copyWith(color: AppColors.ink, fontSize: 14)),
                            ),
                          ]),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  GestureDetector(
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ChooseOccasionScreen())),
                    child: Container(
                      width: 50, height: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.camel.withValues(alpha: 0.4)),
                      ),
                      child: const Icon(Icons.tune, size: 20, color: AppColors.camelLight),
                    ),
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
                    Text(l10n.tr('ATELIER MASTERPIECE', 'تحفة الأتيليه'), style: l10n.caps.copyWith(fontSize: 9)),
                  ]),
                  const SizedBox(height: 4),
                  Text(
                    l10n.tr('Curated Suggestion of the Day', 'اقتراح اليوم المختار'),
                    style: l10n.style(AppTextStyles.headlineSerif),
                  ),
                ]),
              ),
              const Icon(Icons.format_quote, size: 22, color: AppColors.camel),
            ]),
            const SizedBox(height: 12),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(
                flex: 3,
                child: Stack(children: [
                  const ArchImage(asset: 'assets/images/wardrobe_coat.jpg', height: 210, circular: true),
                  PositionedDirectional(
                    top: 10, start: 10,
                    child: _PhotoPill(l10n.tr('98% Wardrobe Harmony', 'توافق ٩٨٪ مع الخزانة')),
                  ),
                  PositionedDirectional(
                    bottom: 10, start: 10,
                    child: _PhotoPill(l10n.tr('Cashmere Overcoat', 'معطف كشمير')),
                  ),
                ]),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 2,
                child: Column(children: [
                  ArchImage(asset: 'assets/images/wardrobe_blouse.jpg', height: 100, label: l10n.tr('WHITE TEE', 'تيشيرت أبيض'), circular: true),
                  const SizedBox(height: 10),
                  ArchImage(asset: 'assets/images/wardrobe_pants.jpg', height: 100, label: l10n.tr('WOOL TROUSERS', 'بنطال صوف'), circular: true),
                ]),
              ),
            ]),
            const SizedBox(height: 12),
            Text(
              l10n.tr('SIGNATURE LOOK #08 • Casual Elegance', 'إطلالة مميزة #٠٨ • أناقة كاجوال'),
              style: l10n.caps.copyWith(fontSize: 9),
            ),
            const SizedBox(height: 6),
            Text(
              l10n.tr(
                'The structural drape of heavy camel cashmere elevates crisp ivory silk against deep charcoal wool.',
                'الانسدال الهيكلي للكشمير الجملي الفاخر يبرز نعومة الحرير العاجي مع الصوف الفحمي العميق.',
              ),
              style: l10n.style(AppTextStyles.body),
            ),
            const SizedBox(height: 12),
            Wrap(spacing: 8, runSpacing: 8, children: [
              _SlotChip(l10n.tr('OUTER', 'الطبقة الخارجية'), 'Max Mara'),
              _SlotChip(l10n.tr('TOP', 'القطعة العلوية'), 'Totême'),
              _SlotChip(l10n.tr('BOTTOM', 'القطعة السفلية'), 'The Row'),
              _SlotChip(l10n.tr('BAG', 'الحقيبة'), 'Bottega'),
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
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const ClothingDetailsScreen()),
                      ),
                      borderRadius: BorderRadius.circular(28),
                      child: Center(
                        child: Text(
                          l10n.tr('View Outfit Details ⇥', 'عرض تفاصيل الإطلالة'),
                          style: l10n.style(AppTextStyles.button),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              GestureDetector(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const ChooseOccasionScreen()),
                ),
                child: Container(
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
                    Text(l10n.tr('Swap Item', 'تبديل قطعة'),
                        style: l10n.style(AppTextStyles.label.copyWith(fontSize: 12))),
                  ]),
                ),
              ),
            ]),
            const SizedBox(height: 20),
            Row(children: [
              Text(l10n.tr('Styling Occasion', 'مناسبة التنسيق'),
                  style: l10n.style(AppTextStyles.headlineSerif)),
              const Spacer(),
              Text(l10n.tr('5 Presets', '٥ قوالب'),
                  style: l10n.caps.copyWith(fontSize: 9, color: AppColors.grayText)),
            ]),
            const SizedBox(height: 10),
            SizedBox(
              height: 42,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ChooseOccasionScreen())),
                    child: _OccChip(Icons.work_outline, l10n.tr('Work & Office', 'العمل والمكتب'), true),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ChooseOccasionScreen())),
                    child: _OccChip(Icons.nightlife_outlined, l10n.tr('Dinner Gala', 'حفل عشاء'), false),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ChooseOccasionScreen())),
                    child: _OccChip(Icons.local_cafe_outlined, l10n.tr('Casual Chic', 'كاجوال أنيق'), false),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ChooseOccasionScreen())),
                    child: _OccChip(Icons.terrain_outlined, l10n.tr('Weekend Escape', 'عطلة نهاية الأسبوع'), false),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ChooseOccasionScreen())),
                    child: _OccChip(Icons.museum_outlined, l10n.tr('Gallery Evening', 'أمسية معرض'), false),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(children: [
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(l10n.tr('Recently Generated', 'المُنشأة مؤخراً'),
                    style: l10n.style(AppTextStyles.headlineSerif)),
                const SizedBox(height: 2),
                Text(
                  l10n.tr('Archived algorithmic combinations', 'تنسيقات ذكية مؤرشفة'),
                  style: l10n.style(const TextStyle(fontFamily: 'Manrope', fontSize: 11, color: AppColors.grayText)),
                ),
              ]),
              const Spacer(),
              GestureDetector(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const ChooseOccasionScreen()),
                ),
                child: Text(l10n.tr('See All ›', 'عرض الكل ‹'),
                    style: l10n.style(AppTextStyles.label.copyWith(fontSize: 12, color: AppColors.bronze))),
              ),
            ]),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(
                child: _GeneratedCard(
                  asset: 'assets/images/guest_drapes.jpg',
                  pill: l10n.tr('Worn 2d ago', 'ارتُديت منذ يومين'),
                  caps: l10n.tr('FORMAL FOCUS', 'طابع رسمي'),
                  title: l10n.tr('Executive Tweed…', 'بدلة تويد تنفيذية…'),
                  meta: l10n.tr('3 Pieces', '٣ قطع'),
                  fit: l10n.tr('94% Fit', 'تطابق ٩٤٪'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _GeneratedCard(
                  asset: 'assets/images/onboarding_stylist.jpg',
                  pill: l10n.tr('Generated', 'مُنشأة'),
                  caps: l10n.tr('RELAXED LUXE', 'فخامة مريحة'),
                  title: l10n.tr('Autumn Silk & Knit…', 'حرير وتريكو الخريف…'),
                  meta: l10n.tr('4 Pieces', '٤ قطع'),
                  fit: l10n.tr('96% Fit', 'تطابق ٩٦٪'),
                ),
              ),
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
                    Text(l10n.tr('Stylist Reflection', 'رؤية المنسّق'),
                        style: l10n.style(AppTextStyles.bodyStrong)),
                    const SizedBox(height: 4),
                    Text(
                      l10n.tr(
                        "Alex, you have worn monochrome dark bases for 4 consecutive days. Today's formula introduces champagne silk and camel cashmere to bring warmth to Paris's overcast horizon.",
                        'أليكس، لقد ارتديت ألواناً داكنة أحادية لـ ٤ أيام متتالية. تنسيق اليوم يضيف حرير الشامبين وكشمير الجملي لمنحك دفئاً وأناقة في أجواء باريس الغائمة.',
                      ),
                      style: l10n.style(AppTextStyles.body.copyWith(fontSize: 12)),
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
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(12)),
      child: Text(label, style: l10n.caps.copyWith(fontSize: 8)),
    );
  }
}

class _SlotChip extends StatelessWidget {
  const _SlotChip(this.slot, this.brand);
  final String slot;
  final String brand;
  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(slot, style: l10n.caps.copyWith(fontSize: 8, color: AppColors.grayText)),
        const SizedBox(height: 2),
        Text(brand, style: AppTextStyles.label.copyWith(fontSize: 12)),
      ]),
    );
  }
}

class _OccChip extends StatelessWidget {
  const _OccChip(this.icon, this.label, this.selected);
  final IconData icon;
  final String label;
  final bool selected;
  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    return Container(
      margin: const EdgeInsetsDirectional.only(end: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: selected ? AppColors.ink : AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: selected ? AppColors.ink : AppColors.border),
      ),
      child: Row(children: [
        Icon(icon, size: 14, color: selected ? AppColors.white : AppColors.bronze),
        const SizedBox(width: 6),
        Text(label, style: l10n.style(AppTextStyles.label.copyWith(fontSize: 12, color: selected ? AppColors.white : AppColors.ink))),
      ]),
    );
  }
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
    final l10n = AppL10n.of(context);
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
          PositionedDirectional(
            top: 8, start: 8,
            child: _PhotoPill(pill),
          ),
        ]),
        Padding(
          padding: const EdgeInsets.all(11),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(caps, style: l10n.caps.copyWith(fontSize: 8)),
            const SizedBox(height: 3),
            Text(title, style: l10n.style(AppTextStyles.bodyStrong.copyWith(fontSize: 13)), overflow: TextOverflow.ellipsis),
            const SizedBox(height: 5),
            Row(children: [
              Text(meta, style: l10n.style(AppTextStyles.body.copyWith(fontSize: 11))),
              const Spacer(),
              Text(fit, style: l10n.style(AppTextStyles.label.copyWith(fontSize: 11, color: AppColors.bronze))),
            ]),
          ]),
        ),
      ]),
    );
  }
}
