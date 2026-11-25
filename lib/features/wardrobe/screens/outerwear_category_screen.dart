import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/styliq_widgets.dart';
import '../../home/screens/home_screen.dart' show StyliQBottomNav, StyliQTab;

/// Outerwear Category — Figma node 2-6658.
/// Static mock data describing the displayed replacement photos; no live services.
class OuterwearCategoryScreen extends StatelessWidget {
  const OuterwearCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ivory,
      bottomNavigationBar: const StyliQBottomNav(active: StyliQTab.wardrobe),
      floatingActionButton: Container(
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
            Text('Add Outerwear', style: AppTextStyles.button.copyWith(color: Colors.white, fontSize: 13)),
          ],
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
                Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    border: Border.all(color: AppColors.border),
                  ),
                  child: const Icon(Icons.arrow_back, size: 18),
                ),
                const SizedBox(width: 12),
                Text('Wardrobe Category',
                    style: AppTextStyles.headlineSerif.copyWith(fontSize: 20)),
                const Spacer(),
                const LanguageToggle(),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text('Outerwear', style: AppTextStyles.headlineSerif.copyWith(fontSize: 30)),
                const SizedBox(width: 8),
                Text('16 Pieces',
                    style: AppTextStyles.label.copyWith(fontSize: 12, color: AppColors.bronze)),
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
                          child: Text('Search field jackets, wool trenches...',
                              style: AppTextStyles.body.copyWith(fontSize: 13, color: AppColors.hint),
                              overflow: TextOverflow.ellipsis),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 46, height: 46,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: const Icon(Icons.tune, size: 18),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 36,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  _FilterPill(label: 'All'),
                  _FilterPill(label: 'Tops'),
                  _FilterPill(label: 'Bottoms'),
                  _FilterPill(label: 'Outerwear', active: true, count: 16),
                  _FilterPill(label: 'Shoes'),
                  _FilterPill(label: 'Accs'),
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
                    Text('Sort: ', style: AppTextStyles.label.copyWith(fontSize: 11, color: AppColors.hint)),
                    Text('Newest', style: AppTextStyles.label.copyWith(fontSize: 11)),
                    const Icon(Icons.keyboard_arrow_down, size: 14),
                  ])),
                  const SizedBox(width: 8),
                  _MetaChip(child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Text('Material: ', style: AppTextStyles.label.copyWith(fontSize: 11, color: AppColors.hint)),
                    Text('Cotton / Twill', style: AppTextStyles.label.copyWith(fontSize: 11)),
                    const SizedBox(width: 2),
                    const Icon(Icons.close, size: 13),
                  ])),
                  const SizedBox(width: 8),
                  _MetaChip(child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Text('Season: ', style: AppTextStyles.label.copyWith(fontSize: 11, color: AppColors.hint)),
                    Text('Autumn', style: AppTextStyles.label.copyWith(fontSize: 11)),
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
                        Text('Curated Capsule Cohesion',
                            style: AppTextStyles.headlineSerif.copyWith(fontSize: 15)),
                        Text('94% match with your autumn base layers',
                            style: AppTextStyles.body.copyWith(fontSize: 11.5, color: AppColors.body)),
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
                        Text('Ready', style: AppTextStyles.label.copyWith(fontSize: 11, color: AppColors.bronze)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            const _OuterwearCard(
              asset: 'assets/images/wardrobe_coat.jpg',
              colorLabel: 'Olive Green',
              curated: true,
              season: 'Fall / Winter',
              edition: 'ATELIER ARCHIVE',
              archived: 'Archived #041',
              name: 'Olive Utility Jacket',
              description: 'Cotton twill field jacket with flap pockets. Structured shoulder, matte garment-dyed finish.',
              outfits: 3,
            ),
            const SizedBox(height: 14),
            const _OuterwearCard(
              asset: 'assets/images/wardrobe_pants.jpg',
              colorLabel: 'Navy Blue',
              curated: false,
              season: 'Fall / Spring',
              edition: 'STUDIO LINE',
              archived: 'Archived #089',
              name: 'Navy Tailored Blazer',
              description: 'Structured two-button blazer with notch lapel. Half-canvas build, naturally breathable weave.',
              outfits: 5,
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
    return Container(
      margin: const EdgeInsets.only(right: 8),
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
              style: AppTextStyles.label.copyWith(
                  fontSize: 12, color: active ? Colors.white : AppColors.ink)),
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

  @override
  Widget build(BuildContext context) {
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
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _ImgTag(icon: Icons.circle, iconColor: AppColors.bronze, text: colorLabel),
                        if (curated) ...[
                          const SizedBox(width: 6),
                          const _ImgTag(text: 'Atelier Curated', filled: true),
                        ],
                      ],
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: CircleAvatar(
                      radius: 17,
                      backgroundColor: Colors.white.withValues(alpha: 0.92),
                      child: const Icon(Icons.favorite_border, size: 17, color: AppColors.ink),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: AppColors.ink,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(season,
                          style: AppTextStyles.label.copyWith(fontSize: 11, color: Colors.white)),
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
                    Text(edition, style: AppTextStyles.caps.copyWith(fontSize: 10)),
                    const Spacer(),
                    Text(archived,
                        style: AppTextStyles.label.copyWith(fontSize: 10.5, color: AppColors.hint)),
                  ],
                ),
                const SizedBox(height: 4),
                Text(name, style: AppTextStyles.headlineSerif.copyWith(fontSize: 20)),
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
                          style: AppTextStyles.body.copyWith(fontSize: 12, color: AppColors.body, height: 1.4)),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Icon(Icons.checkroom, size: 14, color: AppColors.bronze),
                    const SizedBox(width: 5),
                    Text('$outfits Registered Outfits',
                        style: AppTextStyles.label.copyWith(fontSize: 11.5)),
                    const Spacer(),
                    TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text('Details',
                          style: AppTextStyles.label.copyWith(fontSize: 12, color: AppColors.ink)),
                    ),
                    const SizedBox(width: 6),
                    Container(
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
                          Text('Style It',
                              style: AppTextStyles.label.copyWith(fontSize: 12, color: Colors.white)),
                        ],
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
              style: AppTextStyles.label.copyWith(
                  fontSize: 10.5, color: filled ? AppColors.bronze : AppColors.ink)),
        ],
      ),
    );
  }
}
