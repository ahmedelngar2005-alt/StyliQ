import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/styliq_widgets.dart';
import '../../home/screens/home_screen.dart' show StyliQBottomNav, StyliQTab;
import '../data/mock_wardrobe_data.dart';

/// My Wardrobe Main — Figma node 2-7196 (390 x 1197 scroll content).
/// Static mock data; no live services.
class MyWardrobeScreen extends StatelessWidget {
  const MyWardrobeScreen({super.key, this.repository = const MockWardrobeRepository()});

  final MockWardrobeRepository repository;

  @override
  Widget build(BuildContext context) {
    final data = repository;
    return Scaffold(
      backgroundColor: AppColors.ivory,
      bottomNavigationBar: const StyliQBottomNav(active: StyliQTab.wardrobe),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          children: [
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Text('My Wardrobe',
                      style: AppTextStyles.headlineSerif.copyWith(fontSize: 21),
                      overflow: TextOverflow.ellipsis),
                ),
                _IconBtn(icon: Icons.search, onTap: () {}),
                const SizedBox(width: 8),
                _IconBtn(icon: Icons.tune, onTap: () {}),
                const SizedBox(width: 8),
                _IconBtn(icon: Icons.add, onTap: () {}),
                const SizedBox(width: 8),
                const LanguageToggle(),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.circle, size: 7, color: AppColors.bronze),
                const SizedBox(width: 5),
                Text(data.capsule, style: AppTextStyles.caps),
                const Spacer(),
                const Icon(Icons.explore_outlined,
                    size: 14, color: AppColors.bronze),
                const SizedBox(width: 4),
                Text(data.cataloged,
                    style: AppTextStyles.label.copyWith(fontSize: 11)),
              ],
            ),
            const SizedBox(height: 14),
            _InventoryCard(archived: data.archived, stats: data.stats),
            const SizedBox(height: 14),
            SizedBox(
              height: 34,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: data.filters.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, i) {
                  final (label, count) = data.filters[i];
                  final active = i == 0;
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: active ? AppColors.ink : AppColors.white,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(
                          color: active ? AppColors.ink : AppColors.border),
                    ),
                    child: Text('$label  $count',
                        style: AppTextStyles.label.copyWith(
                          fontSize: 12,
                          color: active ? AppColors.white : AppColors.inkSoft,
                        )),
                  );
                },
              ),
            ),
            const SizedBox(height: 18),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text('Curated Pieces',
                    style: AppTextStyles.headlineSerif.copyWith(fontSize: 21)),
                const Spacer(),
                Text('SORT: RECENT', style: AppTextStyles.caps.copyWith(fontSize: 10)),
                const Icon(Icons.keyboard_arrow_down,
                    size: 14, color: AppColors.bronze),
              ],
            ),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.62,
              children: [
                for (final p in data.pieces) _PieceCard(piece: p),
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
                    child: Icon(Icons.auto_awesome,
                        size: 15, color: AppColors.bronze),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Stylist Inspiration',
                            style: AppTextStyles.bodyStrong.copyWith(fontSize: 13)),
                        Text(data.inspiration,
                            style: AppTextStyles.body.copyWith(
                                fontSize: 11, color: AppColors.grayText),
                            overflow: TextOverflow.ellipsis),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.ink,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text('Pair Look',
                        style: AppTextStyles.label
                            .copyWith(fontSize: 11, color: AppColors.white)),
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
              Text('COLLECTION INVENTORY', style: AppTextStyles.caps),
              const Spacer(),
              const Icon(Icons.inventory_2_outlined,
                  size: 16, color: AppColors.bronze),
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
                    text: '  Archived Pieces',
                    style: AppTextStyles.body
                        .copyWith(fontSize: 12, color: AppColors.grayText)),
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
                            style: AppTextStyles.body.copyWith(
                                fontSize: 10, color: AppColors.grayText),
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
  const _PieceCard({required this.piece});
  final WardrobePiece piece;

  @override
  Widget build(BuildContext context) {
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
                  Positioned(
                    top: 8,
                    right: 8,
                    child: CircleAvatar(
                      radius: 13,
                      backgroundColor: AppColors.white.withValues(alpha: 0.92),
                      child: const Icon(Icons.favorite_border,
                          size: 14, color: AppColors.inkSoft),
                    ),
                  ),
                  Positioned(
                    left: 8,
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
                          const Icon(Icons.circle,
                              size: 6, color: AppColors.camel),
                          const SizedBox(width: 4),
                          Text(piece.colorLabel,
                              style: AppTextStyles.label.copyWith(
                                  fontSize: 9, color: AppColors.white)),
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
                Text(piece.category, style: AppTextStyles.caps.copyWith(fontSize: 9)),
                const SizedBox(height: 2),
                Text(piece.name,
                    style: AppTextStyles.headlineSerif.copyWith(fontSize: 14),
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
                          style: AppTextStyles.label.copyWith(fontSize: 9)),
                    ),
                    const Spacer(),
                    Text('${piece.outfits} Outfits',
                        style: AppTextStyles.body
                            .copyWith(fontSize: 10, color: AppColors.grayText)),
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
