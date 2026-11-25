import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/styliq_widgets.dart';

/// My Style Profile — Figma node 2-5555 (long scroll frame).
/// Static mock preferences; no live services.
class MyStyleProfileScreen extends StatelessWidget {
  const MyStyleProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ivory,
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
                Text('Style Profile',
                    style: AppTextStyles.headlineSerif.copyWith(fontSize: 21)),
                const Spacer(),
                const LanguageToggle(),
                const SizedBox(width: 8),
                const CircleAvatar(
                  radius: 17,
                  backgroundImage: AssetImage('assets/images/avatar.jpg'),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                const Icon(Icons.auto_awesome, size: 13, color: AppColors.bronze),
                const SizedBox(width: 5),
                Text('ATELIER PERSONALIZATION', style: AppTextStyles.caps),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Fine-tune your personal aesthetic AI engine for precision outfit '
              'curation and bespoke seasonal capsules.',
              style: AppTextStyles.body.copyWith(fontSize: 13, color: AppColors.body, height: 1.45),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Text('Preferred Styles',
                    style: AppTextStyles.bodyStrong.copyWith(fontSize: 15)),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.camelLight,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text('4 Selected',
                      style: AppTextStyles.label.copyWith(fontSize: 10, color: AppColors.bronze)),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: const [
                _StylePill('Casual', selected: true),
                _StylePill('Minimal', selected: true),
                _StylePill('Classic', selected: true),
                _StylePill('Elegant', selected: true),
                _StylePill('Formal'),
                _StylePill('Sporty'),
                _StylePill('Streetwear'),
                _StylePill('Avant-Garde'),
              ],
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Text('Preferred Color Palette',
                    style: AppTextStyles.bodyStrong.copyWith(fontSize: 15)),
                const Spacer(),
                Text('Recommended base',
                    style: AppTextStyles.label.copyWith(fontSize: 10.5, color: AppColors.hint)),
              ],
            ),
            const SizedBox(height: 10),
            const Row(
              children: [
                Expanded(child: _ColorTile(name: 'Camel Tan', sub: 'Warm neutral', color: Color(0xFFC9A876), picked: true)),
                SizedBox(width: 8),
                Expanded(child: _ColorTile(name: 'Cream / Ivory', sub: 'Soft tone', color: Color(0xFFF3EDE2), picked: true)),
                SizedBox(width: 8),
                Expanded(child: _ColorTile(name: 'Charcoal', sub: 'Deep anchor', color: Color(0xFF3A3A3A), picked: true)),
              ],
            ),
            const SizedBox(height: 8),
            const Row(
              children: [
                Expanded(child: _ColorTile(name: 'Deep Navy', sub: 'Midnight', color: Color(0xFF232A3A), picked: true)),
                SizedBox(width: 8),
                Expanded(child: _ColorTile(name: 'Warm Olive', sub: 'Earth undertone', color: Color(0xFF6B6248), picked: true)),
                SizedBox(width: 8),
                Expanded(child: _ColorTile(name: 'Burgundy', sub: 'Rich berry', color: Color(0xFF7A3040), picked: true)),
              ],
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Text('Avoided Colors',
                    style: AppTextStyles.bodyStrong.copyWith(fontSize: 15)),
                const SizedBox(width: 5),
                const Icon(Icons.block, size: 14, color: Colors.redAccent),
                const Spacer(),
                Text('Excluded by AI',
                    style: AppTextStyles.label.copyWith(fontSize: 10.5, color: AppColors.hint)),
              ],
            ),
            const SizedBox(height: 10),
            const Row(
              children: [
                Expanded(child: _ColorTile(name: 'Neon Orange', color: Color(0xFFE86A2A), avoided: true)),
                SizedBox(width: 8),
                Expanded(child: _ColorTile(name: 'Electric Lime', color: Color(0xFFB8D43A), avoided: true)),
                SizedBox(width: 8),
                Expanded(child: _ColorTile(name: 'Fuchsia Pink', color: Color(0xFFD43A8C), avoided: true)),
              ],
            ),
            const SizedBox(height: 18),
            Text('Preferred Fits & Silhouettes',
                style: AppTextStyles.bodyStrong.copyWith(fontSize: 15)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: const [
                _StylePill('Relaxed Tailored', selected: true),
                _StylePill('Oversized Knitwear', selected: true),
                _StylePill('High-Waisted Structured', selected: true),
                _StylePill('Skinny / Tight'),
              ],
            ),
            const SizedBox(height: 18),
            Text('Favorite Clothing Categories',
                style: AppTextStyles.bodyStrong.copyWith(fontSize: 15)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: const [
                _CategoryChip(Icons.checkroom, 'Trench Coats & Blazers'),
                _CategoryChip(Icons.dry_cleaning, 'Silk Blouses'),
                _CategoryChip(Icons.view_agenda_outlined, 'Pleated Trousers'),
                _CategoryChip(Icons.directions_walk, 'Minimal Footwear'),
                _CategoryChip(Icons.shopping_bag_outlined, 'Leather Tote Bags'),
              ],
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Text('Style Inspiration Moodboard',
                    style: AppTextStyles.headlineSerif.copyWith(fontSize: 19)),
                const Spacer(),
                Text('Active Anchor',
                    style: AppTextStyles.label.copyWith(fontSize: 10.5, color: AppColors.hint)),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: SizedBox(
                height: 300,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Moodboard collage from wardrobe assets
                    Column(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Expanded(child: Image.asset('assets/images/wardrobe_coat.jpg', fit: BoxFit.cover)),
                              Expanded(child: Image.asset('assets/images/wardrobe_blouse.jpg', fit: BoxFit.cover)),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Row(
                            children: [
                              Expanded(child: Image.asset('assets/images/wardrobe_pants.jpg', fit: BoxFit.cover)),
                              Expanded(child: Image.asset('assets/images/wardrobe_bag.jpg', fit: BoxFit.cover)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.transparent, Colors.black.withValues(alpha: 0.62)],
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Container(
                        margin: const EdgeInsets.all(12),
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: AppColors.ink,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.circle, size: 6, color: AppColors.camelLight),
                            const SizedBox(width: 5),
                            Text('MOODBOARD REFERENCE',
                                style: AppTextStyles.caps.copyWith(fontSize: 9, color: Colors.white)),
                          ],
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomLeft,
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Current Mood: Warm Minimalist FW25 Curation',
                                style: AppTextStyles.headlineSerif.copyWith(fontSize: 16, color: Colors.white)),
                            const SizedBox(height: 3),
                            Text('Bespoke wool textures, refined neutrals, tailored drape...',
                                style: AppTextStyles.body.copyWith(fontSize: 11, color: Colors.white70)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.auto_awesome, size: 13, color: AppColors.bronze),
                const SizedBox(width: 5),
                Text('14 visual references',
                    style: AppTextStyles.label.copyWith(fontSize: 11, color: AppColors.hint)),
                const Spacer(),
                Text('+ Upload New Inspiration Photo',
                    style: AppTextStyles.label.copyWith(fontSize: 11.5, color: AppColors.ink)),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _StylePill extends StatelessWidget {
  const _StylePill(this.label, {this.selected = false});
  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
      decoration: BoxDecoration(
        color: selected ? AppColors.ink : AppColors.cream,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (selected) ...[
            const Icon(Icons.check, size: 13, color: Colors.white),
            const SizedBox(width: 5),
          ],
          Text(label,
              style: AppTextStyles.label.copyWith(
                  fontSize: 12, color: selected ? Colors.white : AppColors.ink)),
        ],
      ),
    );
  }
}

class _ColorTile extends StatelessWidget {
  const _ColorTile({required this.name, this.sub, required this.color, this.picked = false, this.avoided = false});
  final String name;
  final String? sub;
  final Color color;
  final bool picked;
  final bool avoided;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            width: 22, height: 22,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color,
              border: Border.all(color: AppColors.border),
            ),
            child: Icon(
              picked ? Icons.check : Icons.close,
              size: 12,
              color: avoided ? Colors.redAccent : Colors.white,
            ),
          ),
          const SizedBox(width: 7),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: AppTextStyles.label.copyWith(fontSize: 10.5),
                    overflow: TextOverflow.ellipsis),
                if (sub != null)
                  Text(sub!,
                      style: AppTextStyles.body.copyWith(fontSize: 8.5, color: AppColors.hint),
                      overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip(this.icon, this.label);
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: AppColors.bronze),
          const SizedBox(width: 6),
          Text(label, style: AppTextStyles.label.copyWith(fontSize: 11.5)),
        ],
      ),
    );
  }
}
