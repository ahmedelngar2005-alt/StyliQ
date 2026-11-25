import 'package:flutter/material.dart';

import '../../../core/locale/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/styliq_widgets.dart';
import '../../home/screens/home_screen.dart' show StyliQBottomNav, StyliQTab;
import '../../stylist/screens/choose_occasion_screen.dart';
import '../data/mock_wardrobe_data.dart';
import 'camera_permission_screen.dart';
import 'clothing_details_screen.dart';
import 'outerwear_category_screen.dart';
import 'wardrobe_filter_screen.dart';

/// My Wardrobe Main — Figma node 2-7196 (390 x 1197 scroll content).
/// Interactive mock wardrobe with filter pills, favorites toggle, and search.
class MyWardrobeScreen extends StatefulWidget {
  const MyWardrobeScreen({super.key, this.repository = const MockWardrobeRepository()});

  final MockWardrobeRepository repository;

  @override
  State<MyWardrobeScreen> createState() => _MyWardrobeScreenState();
}

class _MyWardrobeScreenState extends State<MyWardrobeScreen> {
  String _activeFilter = 'all';
  final Set<String> _favorites = {};
  bool _showSearch = false;
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final ar = l10n.isArabic;
    final data = widget.repository;
    final filters = data.filters(isArabic: ar);
    final allPieces = data.pieces(isArabic: ar);
    final filteredPieces = allPieces.where((p) {
      final matchesCategory = switch (_activeFilter) {
        'outerwear' => p.category == 'OUTERWEAR',
        'tops' => p.category == 'TOPS',
        'bags' => p.category == 'BAGS',
        _ => true,
      };
      final q = _query.trim().toLowerCase();
      final matchesQuery = q.isEmpty ||
          p.name.toLowerCase().contains(q) ||
          p.colorLabel.toLowerCase().contains(q) ||
          p.trait.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();

    return Scaffold(
      bottomNavigationBar: const StyliQBottomNav(active: StyliQTab.wardrobe),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          children: [
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Text(l10n.tr('My Wardrobe', 'خزانتي'),
                      style: l10n.style(AppTextStyles.headlineSerif.copyWith(fontSize: 21)),
                      overflow: TextOverflow.ellipsis),
                ),
                _IconBtn(
                  icon: _showSearch ? Icons.close : Icons.search,
                  onTap: () => setState(() {
                    _showSearch = !_showSearch;
                    if (!_showSearch) _query = '';
                  }),
                ),
                const SizedBox(width: 8),
                _IconBtn(
                  icon: Icons.tune,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const WardrobeFilterScreen()),
                    );
                  },
                ),
                const SizedBox(width: 8),
                _IconBtn(
                  icon: Icons.add,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const CameraPermissionScreen()),
                    );
                  },
                ),
                const SizedBox(width: 8),
                const LanguageToggle(),
              ],
            ),
            if (_showSearch) ...[
              const SizedBox(height: 10),
              TextField(
                onChanged: (v) => setState(() => _query = v),
                style: l10n.style(AppTextStyles.bodyStrong),
                decoration: InputDecoration(
                  hintText: l10n.tr('Search garments, colors, fabrics…', 'ابحث عن القطع، الألوان، الأقمشة…'),
                  hintStyle: l10n.style(AppTextStyles.body.copyWith(color: AppColors.hint)),
                  prefixIcon: const Icon(Icons.search, size: 18, color: AppColors.grayText),
                  filled: true,
                  fillColor: AppColors.white,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(color: AppColors.ink),
                  ),
                ),
              ),
            ],
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.circle, size: 7, color: AppColors.bronze),
                const SizedBox(width: 5),
                Text(data.capsule(isArabic: ar), style: l10n.caps),
                const Spacer(),
                const Icon(Icons.explore_outlined, size: 14, color: AppColors.bronze),
                const SizedBox(width: 4),
                Text(data.cataloged(isArabic: ar),
                    style: l10n.style(AppTextStyles.label.copyWith(fontSize: 11))),
              ],
            ),
            const SizedBox(height: 14),
            _InventoryCard(archived: data.archived, stats: data.stats(isArabic: ar)),
            const SizedBox(height: 14),
            SizedBox(
              height: 34,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: filters.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, i) {
                  final (key, label, count) = filters[i];
                  final active = _activeFilter == key;
                  return GestureDetector(
                    onTap: () {
                      setState(() => _activeFilter = key);
                      if (key == 'outerwear') {
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const OuterwearCategoryScreen()),
                        );
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: active ? AppColors.ink : AppColors.white,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                            color: active ? AppColors.ink : AppColors.border),
                      ),
                      child: Text('$label  $count',
                          style: l10n.style(AppTextStyles.label.copyWith(
                            fontSize: 12,
                            color: active ? AppColors.white : AppColors.inkSoft,
                          ))),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 18),
            GestureDetector(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const WardrobeFilterScreen()),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(l10n.tr('Curated Pieces', 'قطع مختارة'),
                      style: l10n.style(AppTextStyles.headlineSerif.copyWith(fontSize: 21))),
                  const Spacer(),
                  Text(l10n.tr('SORT: RECENT', 'ترتيب: الأحدث'),
                      style: l10n.caps.copyWith(fontSize: 10)),
                  const Icon(Icons.keyboard_arrow_down, size: 14, color: AppColors.bronze),
                ],
              ),
            ),
            const SizedBox(height: 12),
            if (filteredPieces.isEmpty)
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  children: [
                    const Icon(Icons.checkroom_outlined, size: 32, color: AppColors.bronze),
                    const SizedBox(height: 8),
                    Text(
                      l10n.tr('No matching pieces in this view.', 'لا توجد قطع مطابقة في هذا التصنيف.'),
                      style: l10n.style(AppTextStyles.body),
                    ),
                  ],
                ),
              )
            else
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.62,
                children: [
                  for (final p in filteredPieces)
                    GestureDetector(
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const ClothingDetailsScreen()),
                      ),
                      child: _PieceCard(
                        piece: p,
                        isFav: _favorites.contains(p.image),
                        onToggleFav: () => setState(() {
                          _favorites.contains(p.image)
                              ? _favorites.remove(p.image)
                              : _favorites.add(p.image);
                        }),
                      ),
                    ),
                ],
              ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.creamDeep,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 16,
                    backgroundColor: AppColors.camelLight,
                    child: Icon(Icons.auto_awesome, size: 15, color: AppColors.bronze),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.tr('Stylist Inspiration', 'إلهام المنسّق'),
                            style: l10n.style(AppTextStyles.bodyStrong.copyWith(fontSize: 13))),
                        Text(data.inspiration(isArabic: ar),
                            style: l10n.style(AppTextStyles.body.copyWith(
                                fontSize: 11, color: AppColors.grayText)),
                            overflow: TextOverflow.ellipsis),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const ChooseOccasionScreen()),
                    ),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppColors.ink,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(l10n.tr('Pair Look', 'تنسيق إطلالة'),
                          style: l10n.style(AppTextStyles.label
                              .copyWith(fontSize: 11, color: AppColors.white))),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _IconBtn extends StatelessWidget {
  const _IconBtn({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: AppColors.white,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.border),
        ),
        child: Icon(icon, size: 17, color: AppColors.inkSoft),
      ),
    );
  }
}

class _InventoryCard extends StatelessWidget {
  const _InventoryCard({required this.archived, required this.stats});
  final int archived;
  final Map<String, int> stats;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(l10n.tr('COLLECTION INVENTORY', 'جرد المجموعة'), style: l10n.caps),
              const Spacer(),
              const Icon(Icons.inventory_2_outlined, size: 16, color: AppColors.bronze),
            ],
          ),
          const SizedBox(height: 8),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                    text: '$archived',
                    style: AppTextStyles.headlineSerif.copyWith(fontSize: 30)),
                TextSpan(
                    text: l10n.tr('  Archived Pieces', '  قطعة مؤرشفة'),
                    style: l10n.style(AppTextStyles.body
                        .copyWith(fontSize: 12, color: AppColors.grayText))),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              for (final e in stats.entries) ...[
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Text(e.key,
                            style: l10n.style(AppTextStyles.body.copyWith(
                                fontSize: 10, color: AppColors.grayText)),
                            overflow: TextOverflow.ellipsis),
                        Text('${e.value}',
                            style:
                                AppTextStyles.bodyStrong.copyWith(fontSize: 15)),
                      ],
                    ),
                  ),
                ),
                if (e.key != stats.keys.last) const SizedBox(width: 8),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _PieceCard extends StatelessWidget {
  const _PieceCard({required this.piece, required this.isFav, required this.onToggleFav});
  final WardrobePiece piece;
  final bool isFav;
  final VoidCallback onToggleFav;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final catLabel = switch (piece.category) {
      'OUTERWEAR' => l10n.tr('OUTERWEAR', 'معاطف'),
      'TOPS' => l10n.tr('TOPS', 'علوي'),
      'BAGS' => l10n.tr('BAGS', 'حقائب'),
      _ => piece.category,
    };
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(18)),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(piece.image, fit: BoxFit.cover),
                  PositionedDirectional(
                    top: 8,
                    end: 8,
                    child: GestureDetector(
                      onTap: onToggleFav,
                      child: CircleAvatar(
                        radius: 13,
                        backgroundColor: AppColors.white.withValues(alpha: 0.92),
                        child: Icon(
                          isFav ? Icons.favorite : Icons.favorite_border,
                          size: 14,
                          color: isFav ? AppColors.error : AppColors.inkSoft,
                        ),
                      ),
                    ),
                  ),
                  PositionedDirectional(
                    start: 8,
                    bottom: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.ink.withValues(alpha: 0.85),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.circle, size: 6, color: AppColors.camel),
                          const SizedBox(width: 4),
                          Text(piece.colorLabel,
                              style: l10n.style(AppTextStyles.label.copyWith(
                                  fontSize: 9, color: AppColors.white))),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(catLabel, style: l10n.caps.copyWith(fontSize: 9)),
                const SizedBox(height: 2),
                Text(piece.name,
                    style: l10n.style(AppTextStyles.headlineSerif.copyWith(fontSize: 14)),
                    overflow: TextOverflow.ellipsis),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.creamDeep,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(piece.trait,
                          style: l10n.style(AppTextStyles.label.copyWith(fontSize: 9))),
                    ),
                    const Spacer(),
                    Text(l10n.tr('${piece.outfits} Outfits', '${piece.outfits} إطلالات'),
                        style: l10n.style(AppTextStyles.body
                            .copyWith(fontSize: 10, color: AppColors.grayText))),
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
