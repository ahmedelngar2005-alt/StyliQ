import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../home/screens/home_screen.dart' show StyliQBottomNav, StyliQTab;

/// Clothing Details — Figma node 2-6890.
/// Static mock data describing the displayed replacement photos; no live services.
class ClothingDetailsScreen extends StatelessWidget {
  const ClothingDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                GestureDetector(
                  onTap: () => Navigator.of(context).maybePop(),
                  child: const _CircleBtn(icon: Icons.arrow_back),
                ),
                const SizedBox(width: 12),
                Text('Garment Detail',
                    style: AppTextStyles.headlineSerif.copyWith(fontSize: 21)),
                const Spacer(),
                GestureDetector(
                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Saved to favourites.'))),
                  child: const _CircleBtn(icon: Icons.favorite, filled: true),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Share link copied.'))),
                  child: const _CircleBtn(icon: Icons.ios_share),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  decoration: BoxDecoration(
                    color: AppColors.camelLight,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.auto_awesome, size: 14, color: AppColors.bronze),
                      const SizedBox(width: 6),
                      Text('ATELIER ARCHIVE',
                          style: AppTextStyles.caps.copyWith(color: AppColors.bronze)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Hero
            ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: SizedBox(
                height: 340,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset('assets/images/wardrobe_coat.jpg', fit: BoxFit.cover),
                    Align(
                      alignment: Alignment.topLeft,
                      child: _Chip(
                        dot: true,
                        text: 'Pristine Condition',
                        margin: const EdgeInsets.all(12),
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: _Chip(
                        icon: Icons.rotate_90_degrees_ccw,
                        text: '360° STUDIO',
                        margin: const EdgeInsets.all(12),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Text('OUTERWEAR', style: AppTextStyles.caps),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.cream,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.auto_awesome, size: 12, color: AppColors.bronze),
                      const SizedBox(width: 4),
                      Text('Top 5% Worn',
                          style: AppTextStyles.label.copyWith(fontSize: 11, color: AppColors.bronze)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text('Olive Utility Jacket', style: AppTextStyles.headlineSerif),
            const SizedBox(height: 4),
            Text('Atelier Collection / Studio Line',
                style: AppTextStyles.body.copyWith(color: AppColors.body)),
            const SizedBox(height: 16),
            Row(
              children: [
                Text('Garment Specifications',
                    style: AppTextStyles.headlineSerif.copyWith(fontSize: 19)),
                const Spacer(),
                Text('Verified Specs',
                    style: AppTextStyles.label.copyWith(fontSize: 11, color: AppColors.bronze)),
              ],
            ),
            const SizedBox(height: 10),
            const Row(
              children: [
                Expanded(
                  child: _SpecTile(
                    label: 'COLOR',
                    value: 'Olive Green',
                    sub: 'Warm Khaki Tone',
                    dotColor: Color(0xFF6B6248),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: _SpecTile(
                    label: 'PATTERN',
                    value: 'Solid',
                    sub: 'Matte Weave',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.cream,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 20,
                    backgroundColor: AppColors.camelLight,
                    child: Icon(Icons.texture, color: AppColors.bronze, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('COMPOSITION', style: AppTextStyles.caps.copyWith(fontSize: 10)),
                        const SizedBox(height: 2),
                        Text('100% Cotton Twill',
                            style: AppTextStyles.headlineSerif.copyWith(fontSize: 17)),
                        Text('Heavyweight garment-dyed weave',
                            style: AppTextStyles.body.copyWith(fontSize: 12, color: AppColors.body)),
                      ],
                    ),
                  ),
                  const Icon(Icons.check_circle, color: AppColors.camel, size: 20),
                ],
              ),
            ),
            const SizedBox(height: 10),
            const Row(
              children: [
                Expanded(
                  child: _SpecTile(
                    icon: Icons.ac_unit,
                    label: 'SEASONALITY',
                    value: 'Autumn / Winter',
                    sub: 'Thermal Weight: Heavy',
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: _SpecTile(
                    label: 'WEAR METRICS',
                    value: '14 Outfits',
                    sub: 'Logged Oct 2024',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Text('STYLE ARCHETYPE', style: AppTextStyles.caps),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text('Minimal Classic & Utility Tailoring',
                      style: AppTextStyles.headlineSerif.copyWith(fontSize: 20)),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.cream,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Text('Capsule\nStaple',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.label.copyWith(fontSize: 11)),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.cream,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.dry_cleaning, size: 16, color: AppColors.bronze),
                      const SizedBox(width: 6),
                      Text('GARMENT CARE & NOTES',
                          style: AppTextStyles.caps.copyWith(color: AppColors.bronze)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Machine wash cold, hang dry. Pairs effortlessly with ivory cotton '
                    'tees and straight-leg denim. Steam lightly between seasonal wears.',
                    style: AppTextStyles.body.copyWith(fontSize: 13, color: AppColors.body, height: 1.45),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Icon(Icons.dry_cleaning, size: 16, color: AppColors.ink),
                const SizedBox(width: 6),
                Text('Styling Synergy',
                    style: AppTextStyles.headlineSerif.copyWith(fontSize: 19)),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.camelLight,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text('2 Outfits Created',
                      style: AppTextStyles.label.copyWith(fontSize: 11, color: AppColors.bronze)),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Row(
              children: [
                Expanded(
                  child: _SynergyCard(
                    asset: 'assets/images/wardrobe_blouse.jpg',
                    slot: 'Base Layer',
                    name: 'Ivory Cotton Tee',
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: _SynergyCard(
                    asset: 'assets/images/wardrobe_pants.jpg',
                    slot: 'Tailored Layer',
                    name: 'Navy Tailored Blazer',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            SizedBox(
              height: 52,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.ink,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
                ),
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Edit garment — demo only.'))),
                icon: const Icon(Icons.edit_note, color: Colors.white),
                label: Text('Edit Garment Details',
                    style: AppTextStyles.button.copyWith(color: Colors.white)),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _CircleBtn extends StatelessWidget {
  const _CircleBtn({required this.icon, this.filled = false});
  final IconData icon;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: filled ? AppColors.ink : Colors.white,
        border: Border.all(color: AppColors.border),
      ),
      child: Icon(icon, size: 18, color: filled ? AppColors.camelLight : AppColors.ink),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.text, this.icon, this.dot = false, this.margin = EdgeInsets.zero});
  final String text;
  final IconData? icon;
  final bool dot;
  final EdgeInsets margin;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (dot) ...[
            const Icon(Icons.circle, size: 7, color: AppColors.bronze),
            const SizedBox(width: 5),
          ],
          if (icon != null) ...[
            Icon(icon, size: 13, color: AppColors.ink),
            const SizedBox(width: 4),
          ],
          Text(text, style: AppTextStyles.label.copyWith(fontSize: 11)),
        ],
      ),
    );
  }
}

class _SpecTile extends StatelessWidget {
  const _SpecTile({required this.label, required this.value, required this.sub, this.dotColor, this.icon});
  final String label;
  final String value;
  final String sub;
  final Color? dotColor;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Icon(icon, size: 12, color: AppColors.bronze),
                const SizedBox(width: 4),
              ],
              Text(label, style: AppTextStyles.caps.copyWith(fontSize: 10)),
              if (dotColor != null) ...[
                const Spacer(),
                Icon(Icons.circle, size: 12, color: dotColor),
              ],
            ],
          ),
          const SizedBox(height: 6),
          Text(value, style: AppTextStyles.headlineSerif.copyWith(fontSize: 17)),
          const SizedBox(height: 2),
          Text(sub, style: AppTextStyles.body.copyWith(fontSize: 11, color: AppColors.hint)),
        ],
      ),
    );
  }
}

class _SynergyCard extends StatelessWidget {
  const _SynergyCard({required this.asset, required this.slot, required this.name});
  final String asset;
  final String slot;
  final String name;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 140,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(asset, fit: BoxFit.cover),
                Align(
                  alignment: Alignment.topLeft,
                  child: Container(
                    margin: const EdgeInsets.all(8),
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(slot, style: AppTextStyles.label.copyWith(fontSize: 10)),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Text(name, style: AppTextStyles.headlineSerif.copyWith(fontSize: 15)),
          ),
        ],
      ),
    );
  }
}
