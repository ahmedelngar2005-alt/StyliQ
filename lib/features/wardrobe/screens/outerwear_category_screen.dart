import 'package:flutter/material.dart';

import '../../../core/locale/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/styliq_widgets.dart';
import '../../home/screens/home_screen.dart' show StyliQBottomNav, StyliQTab;
import '../../stylist/screens/choose_occasion_screen.dart';
import 'camera_permission_screen.dart';
import 'clothing_details_screen.dart';
import 'wardrobe_filter_screen.dart';

/// Outerwear Category — Figma node 2-6658.
/// Interactive mock category view with EN / AR localization.
class OuterwearCategoryScreen extends StatefulWidget {
  const OuterwearCategoryScreen({super.key});

  @override
  State<OuterwearCategoryScreen> createState() => _OuterwearCategoryScreenState();
}

class _OuterwearCategoryScreenState extends State<OuterwearCategoryScreen> {
  final Set<int> _favs = {};

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    return Scaffold(
      bottomNavigationBar: const StyliQBottomNav(active: StyliQTab.wardrobe),
      floatingActionButton: GestureDetector(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const CameraPermissionScreen()),
        ),
        child: Container(
          height: 46,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          decoration: BoxDecoration(
            color: AppColors.ink,
            borderRadius: BorderRadius.circular(23),
            boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 4))],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.add, color: Colors.white, size: 18),
              const SizedBox(width: 6),
              Text(l10n.tr('Add Outerwear', 'إضافة معطف'),
                  style: l10n.style(AppTextStyles.button.copyWith(color: Colors.white, fontSize: 13))),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          children: [
            const SizedBox(height: 8),
            Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.of(context).maybePop(),
                  child: Container(
                    width: 40, height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      border: Border.all(color: AppColors.border),
                    ),
                    child: const Icon(Icons.arrow_back, size: 18),
                  ),
                ),
                const SizedBox(width: 12),
                Text(l10n.tr('Wardrobe Category', 'تصنيف الخزانة'),
                    style: l10n.style(AppTextStyles.headlineSerif.copyWith(fontSize: 20))),
                const Spacer(),
                const LanguageToggle(),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(l10n.tr('Outerwear', 'المعاطف والسترات'),
                    style: l10n.style(AppTextStyles.headlineSerif.copyWith(fontSize: 30))),
                const SizedBox(width: 8),
                Text(l10n.tr('16 Pieces', '١٦ قطعة'),
                    style: l10n.style(AppTextStyles.label.copyWith(fontSize: 12, color: AppColors.bronze))),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 46,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(23),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.search, size: 18, color: AppColors.hint),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            l10n.tr('Search field jackets, wool trenches...', 'ابحث عن الجاكيتات والمعاطف الصوفية...'),
                            style: l10n.style(AppTextStyles.body.copyWith(fontSize: 13, color: AppColors.hint)),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const WardrobeFilterScreen()),
                  ),
                  child: Container(
                    width: 46, height: 46,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: const Icon(Icons.tune, size: 18),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 36,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _FilterPill(label: l10n.tr('All', 'الكل')),
                  _FilterPill(label: l10n.tr('Tops', 'علوي')),
                  _FilterPill(label: l10n.tr('Bottoms', 'سفلي')),
                  _FilterPill(label: l10n.tr('Outerwear', 'معاطف'), active: true, count: 16),
                  _FilterPill(label: l10n.tr('Shoes', 'أحذية')),
                  _FilterPill(label: l10n.tr('Accs', 'إكسسوارات')),
                ],
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 32,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _MetaChip(child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Text(l10n.tr('Sort: ', 'الترتيب: '), style: l10n.style(AppTextStyles.label.copyWith(fontSize: 11, color: AppColors.hint))),
                    Text(l10n.tr('Newest', 'الأحدث'), style: l10n.style(AppTextStyles.label.copyWith(fontSize: 11))),
                    const Icon(Icons.keyboard_arrow_down, size: 14),
                  ])),
                  const SizedBox(width: 8),
                  _MetaChip(child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Text(l10n.tr('Material: ', 'الخامة: '), style: l10n.style(AppTextStyles.label.copyWith(fontSize: 11, color: AppColors.hint))),
                    Text(l10n.tr('Cotton / Twill', 'قطن / تويل'), style: l10n.style(AppTextStyles.label.copyWith(fontSize: 11))),
                    const SizedBox(width: 2),
                    const Icon(Icons.close, size: 13),
                  ])),
                  const SizedBox(width: 8),
                  _MetaChip(child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Text(l10n.tr('Season: ', 'الموسم: '), style: l10n.style(AppTextStyles.label.copyWith(fontSize: 11, color: AppColors.hint))),
                    Text(l10n.tr('Autumn', 'خريف'), style: l10n.style(AppTextStyles.label.copyWith(fontSize: 11))),
                    const Icon(Icons.keyboard_arrow_down, size: 14),
                  ])),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 18,
                    backgroundColor: AppColors.camelLight,
                    child: Icon(Icons.auto_awesome, size: 16, color: AppColors.bronze),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.tr('Curated Capsule Cohesion', 'تناسق الكبسولة المختارة'),
                            style: l10n.style(AppTextStyles.headlineSerif.copyWith(fontSize: 15))),
                        Text(l10n.tr('94% match with your autumn base layers', 'تطابق ٩٤٪ مع أساسيات الخريف لديك'),
                            style: l10n.style(AppTextStyles.body.copyWith(fontSize: 11.5, color: AppColors.body))),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppColors.cream,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.check_circle_outline, size: 12, color: AppColors.bronze),
                        const SizedBox(width: 3),
                        Text(l10n.tr('Ready', 'جاهز'),
                            style: l10n.style(AppTextStyles.label.copyWith(fontSize: 11, color: AppColors.bronze))),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            _OuterwearCard(
              asset: 'assets/images/wardrobe_coat.jpg',
              colorLabel: l10n.tr('Olive Green', 'أخضر زيتي'),
              curated: true,
              season: l10n.tr('Fall / Winter', 'خريف / شتاء'),
              edition: l10n.tr('ATELIER ARCHIVE', 'أرشيف الأتيليه'),
              archived: l10n.tr('Archived #041', 'مؤرشف #٠٤١'),
              name: l10n.tr('Olive Utility Jacket', 'جاكيت عملي زيتي'),
              description: l10n.tr(
                'Cotton twill field jacket with flap pockets. Structured shoulder, matte garment-dyed finish.',
                'جاكيت قطن تويل بجيوب أمامية وأكتاف محددة بلون مطفي أنيق.',
              ),
              outfits: 3,
              isFav: _favs.contains(0),
              onToggleFav: () => setState(() {
                _favs.contains(0) ? _favs.remove(0) : _favs.add(0);
              }),
            ),
            const SizedBox(height: 14),
            _OuterwearCard(
              asset: 'assets/images/wardrobe_pants.jpg',
              colorLabel: l10n.tr('Navy Blue', 'أزرق كحلي'),
              curated: false,
              season: l10n.tr('Fall / Spring', 'خريف / ربيع'),
              edition: l10n.tr('STUDIO LINE', 'خط الاستوديو'),
              archived: l10n.tr('Archived #089', 'مؤرشف #٠٨٩'),
              name: l10n.tr('Navy Tailored Blazer', 'بليزر كحلي مفصل'),
              description: l10n.tr(
                'Structured two-button blazer with notch lapel. Half-canvas build, naturally breathable weave.',
                'بليزر رسمي بزرين وياقة كلاسيكية، بنسيج مسامي مريح.',
              ),
              outfits: 5,
              isFav: _favs.contains(1),
              onToggleFav: () => setState(() {
                _favs.contains(1) ? _favs.remove(1) : _favs.add(1);
              }),
            ),
            const SizedBox(height: 90),
          ],
        ),
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({required this.label, this.active = false, this.count});
  final String label;
  final bool active;
  final int? count;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    return Container(
      margin: const EdgeInsetsDirectional.only(end: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: active ? AppColors.ink : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: active ? AppColors.ink : AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label,
              style: l10n.style(AppTextStyles.label.copyWith(
                  fontSize: 12, color: active ? Colors.white : AppColors.ink))),
          if (active && count != null) ...[
            const SizedBox(width: 4),
            Text('$count',
                style: AppTextStyles.label.copyWith(fontSize: 12, color: AppColors.camelLight)),
          ],
        ],
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(16),
      ),
      child: child,
    );
  }
}

class _OuterwearCard extends StatelessWidget {
  const _OuterwearCard({
    required this.asset,
    required this.colorLabel,
    required this.curated,
    required this.season,
    required this.edition,
    required this.archived,
    required this.name,
    required this.description,
    required this.outfits,
    required this.isFav,
    required this.onToggleFav,
  });

  final String asset;
  final String colorLabel;
  final bool curated;
  final String season;
  final String edition;
  final String archived;
  final String name;
  final String description;
  final int outfits;
  final bool isFav;
  final VoidCallback onToggleFav;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 230,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(asset, fit: BoxFit.cover),
                Align(
                  alignment: AlignmentDirectional.topStart,
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _ImgTag(icon: Icons.circle, iconColor: AppColors.bronze, text: colorLabel),
                        if (curated) ...[
                          const SizedBox(width: 6),
                          _ImgTag(text: l10n.tr('Atelier Curated', 'اختيار الأتيليه'), filled: true),
                        ],
                      ],
                    ),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional.topEnd,
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: GestureDetector(
                      onTap: onToggleFav,
                      child: CircleAvatar(
                        radius: 17,
                        backgroundColor: Colors.white.withValues(alpha: 0.92),
                        child: Icon(
                          isFav ? Icons.favorite : Icons.favorite_border,
                          size: 17,
                          color: isFav ? AppColors.error : AppColors.ink,
                        ),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional.bottomStart,
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: AppColors.ink,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(season,
                          style: l10n.style(AppTextStyles.label.copyWith(fontSize: 11, color: Colors.white))),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(edition, style: l10n.caps.copyWith(fontSize: 10)),
                    const Spacer(),
                    Text(archived,
                        style: l10n.style(AppTextStyles.label.copyWith(fontSize: 10.5, color: AppColors.hint))),
                  ],
                ),
                const SizedBox(height: 4),
                Text(name, style: l10n.style(AppTextStyles.headlineSerif.copyWith(fontSize: 20))),
                const SizedBox(height: 4),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 2),
                      child: Icon(Icons.auto_awesome, size: 13, color: AppColors.bronze),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(description,
                          style: l10n.style(AppTextStyles.body.copyWith(fontSize: 12, color: AppColors.body, height: 1.4))),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Icon(Icons.checkroom, size: 14, color: AppColors.bronze),
                    const SizedBox(width: 5),
                    Text(l10n.tr('$outfits Registered Outfits', '$outfits إطلالات مسجلة'),
                        style: l10n.style(AppTextStyles.label.copyWith(fontSize: 11.5))),
                    const Spacer(),
                    TextButton(
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const ClothingDetailsScreen()),
                      ),
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(l10n.tr('Details', 'التفاصيل'),
                          style: l10n.style(AppTextStyles.label.copyWith(fontSize: 12, color: AppColors.ink))),
                    ),
                    const SizedBox(width: 6),
                    GestureDetector(
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const ChooseOccasionScreen()),
                      ),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                        decoration: BoxDecoration(
                          color: AppColors.ink,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.auto_awesome, size: 12, color: AppColors.camelLight),
                            const SizedBox(width: 4),
                            Text(l10n.tr('Style It', 'نسّقها'),
                                style: l10n.style(AppTextStyles.label.copyWith(fontSize: 12, color: Colors.white))),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ImgTag extends StatelessWidget {
  const _ImgTag({required this.text, this.icon, this.iconColor, this.filled = false});
  final String text;
  final IconData? icon;
  final Color? iconColor;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: filled ? AppColors.camelLight : Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 7, color: iconColor ?? AppColors.bronze),
            const SizedBox(width: 4),
          ],
          Text(text,
              style: l10n.style(AppTextStyles.label.copyWith(
                  fontSize: 10.5, color: filled ? AppColors.bronze : AppColors.ink))),
        ],
      ),
    );
  }
}
