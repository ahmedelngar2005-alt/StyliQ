import 'package:flutter/material.dart';
import 'package:styliq/core/theme/app_colors.dart';
import 'package:styliq/core/theme/app_text_styles.dart';
import 'package:styliq/core/widgets/styliq_widgets.dart';
import 'package:styliq/features/settings/screens/theme_preview_screen.dart';

class ThemeGalleryScreen extends StatefulWidget {
  const ThemeGalleryScreen({super.key});

  @override
  State<ThemeGalleryScreen> createState() => _ThemeGalleryScreenState();
}

class _ThemeGalleryScreenState extends State<ThemeGalleryScreen> {
  int _applied = 0;
  int _selected = 0;

  Future<void> _openPreview() async {
    final applied = await Navigator.of(context).push<bool>(MaterialPageRoute(builder: (_) => const ThemePreviewScreen()));
    if (applied == true && mounted) {
      setState(() {
        _applied = 1; // Cute Pink is the designed live preview (Figma 5-8556)
        _selected = 1;
      });
    }
  }

  static const _themes = [
    ('Minimal Beige', 'Active', 'Editorial Quiet Luxury', Color(0xFFF7EFE6), Color(0xFFD5BD9D), Color(0xFF1C1B18), true),
    ('Cute Pink', 'Atelier Edition', 'Feminine Haute Couture', Color(0xFFFCEAF1), Color(0xFFF8C8DC), Color(0xFF684653), false),
    ('Sage Green', 'Botanical', 'Organic Linen Mood', Color(0xFFEFF3EA), Color(0xFFA9BD9F), Color(0xFF3C4A36), false),
    ('Soft Lavender', 'Ethereal', 'Calm & Velvet Luster', Color(0xFFF1EEF8), Color(0xFFC9BFE3), Color(0xFF4E4664), false),
    ('Rose Blush', 'Romantic', 'Dusty Velvet Accent', Color(0xFFF9EFEA), Color(0xFFDDB0A4), Color(0xFF6B463E), false),
    ('Ocean Blue', 'Serene', 'Riviera Sartorial Mood', Color(0xFFEBF2F6), Color(0xFFA8C4D8), Color(0xFF2E4456), false),
    ('Classic Dark', 'Champagne Accents', 'Nocturne Atelier', Color(0xFF2A2622), Color(0xFF6B5B40), Color(0xFFE8D9BE), false),
    ('Pure White', 'Alabaster', 'Architectural Clean', Color(0xFFFFFFFF), Color(0xFFE4E2DC), Color(0xFF232323), false),
    ('Midnight Black', 'True OLED', 'High-Contrast Noir', Color(0xFF000000), Color(0xFF3A3A3A), Color(0xFFEDEAE3), false),
    ('Automatic / System', 'Dynamic', 'Circadian Adaptive Cycle', Color(0xFFF7EFE6), Color(0xFF2A2622), Color(0xFFD5BD9D), false),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ivory,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          children: [
            const Row(
              children: [
                BackCircle(),
                Expanded(child: Center(child: Text('Atelier Settings', style: AppTextStyles.bodyStrong))),
                LanguageToggle(compact: true),
                SizedBox(width: 8),
                CircleAvatar(radius: 16, backgroundImage: AssetImage('assets/images/avatar.jpg')),
              ],
            ),
            const SizedBox(height: 16),
            const ChipPill(label: 'ATELIER AESTHETICS'),
            const SizedBox(height: 12),
            const Text('Curate Your Atelier Atmosphere', style: AppTextStyles.displayMedium),
            const SizedBox(height: 6),
            const Text(
              'Select a visual mood that reflects your sartorial energy. Themes seamlessly adjust canvas, card surfaces, and digital drape accents.',
              style: AppTextStyles.body,
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.ink, width: 1.3),
              ),
              child: Row(children: [
                _MiniPreview(bg: _themes[_applied].$4, mid: _themes[_applied].$5, fg: _themes[_applied].$6),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(_themes[_applied].$1, style: AppTextStyles.bodyStrong),
                    const SizedBox(height: 2),
                    Text('Live Palette Synchronized', style: AppTextStyles.body.copyWith(fontSize: 11)),
                  ]),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                  decoration: BoxDecoration(color: AppColors.camelLight, borderRadius: BorderRadius.circular(12)),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Container(width: 6, height: 6, decoration: const BoxDecoration(color: AppColors.bronze, shape: BoxShape.circle)),
                    const SizedBox(width: 5),
                    Text('Applied', style: AppTextStyles.caps.copyWith(fontSize: 9)),
                  ]),
                ),
              ]),
            ),
            const SizedBox(height: 14),
            for (final (i, t) in _themes.indexed) ...[
              GestureDetector(
                onTap: () => setState(() => _selected = i),
                child: _ThemeRow(
                  name: t.$1, tag: t.$2, tagline: t.$3, bg: t.$4, mid: t.$5, fg: t.$6, active: i == _applied,
                  selected: i == _selected,
                  onInspect: i == 1
                      ? _openPreview
                      : () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Demo: the live canvas preview is built for the Cute Pink theme only.'))),
                ),
              ),
              const SizedBox(height: 10),
            ],
            const SizedBox(height: 10),
            PillButton(label: 'Apply Theme', onPressed: () {
              setState(() => _applied = _selected);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${_themes[_selected].$1} applied (demo mock state; app-wide recolor not wired).')));
            }),
            const SizedBox(height: 14),
            Center(
              child: GestureDetector(
                onTap: _openPreview,
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.visibility_outlined, size: 15, color: AppColors.ink),
                  const SizedBox(width: 6),
                  Text('Preview Theme on Live Canvas', style: AppTextStyles.link.copyWith(decoration: TextDecoration.none)),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniPreview extends StatelessWidget {
  const _MiniPreview({required this.bg, required this.mid, required this.fg});
  final Color bg;
  final Color mid;
  final Color fg;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 84, height: 56,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(width: 34, height: 5, decoration: BoxDecoration(color: fg, borderRadius: BorderRadius.circular(3))),
        const SizedBox(height: 5),
        Row(children: [
          Expanded(child: Container(height: 16, decoration: BoxDecoration(color: mid, borderRadius: BorderRadius.circular(5)))),
          const SizedBox(width: 5),
          Expanded(child: Container(height: 16, decoration: BoxDecoration(color: mid.withValues(alpha: 0.5), borderRadius: BorderRadius.circular(5)))),
        ]),
        const SizedBox(height: 5),
        Container(width: 48, height: 4, decoration: BoxDecoration(color: fg.withValues(alpha: 0.45), borderRadius: BorderRadius.circular(2))),
      ]),
    );
  }
}

class _ThemeRow extends StatelessWidget {
  const _ThemeRow({required this.name, required this.tag, required this.tagline, required this.bg, required this.mid, required this.fg, required this.active, this.selected = false, this.onInspect});
  final String name;
  final String tag;
  final String tagline;
  final Color bg;
  final Color mid;
  final Color fg;
  final bool active;
  final bool selected;
  final VoidCallback? onInspect;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: (active || selected) ? AppColors.ink : AppColors.border, width: (active || selected) ? 1.3 : 1),
      ),
      child: Row(children: [
        _MiniPreview(bg: bg, mid: mid, fg: fg),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Flexible(child: Text(name, style: AppTextStyles.bodyStrong.copyWith(fontSize: 13), overflow: TextOverflow.ellipsis)),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(color: AppColors.cream, borderRadius: BorderRadius.circular(10)),
                child: Text(tag, style: AppTextStyles.caps.copyWith(fontSize: 8)),
              ),
              if (active) ...[
                const SizedBox(width: 4),
                const Icon(Icons.check_circle, size: 15, color: AppColors.ink),
              ],
            ]),
            const SizedBox(height: 3),
            Text(tagline, style: AppTextStyles.body.copyWith(fontSize: 11), overflow: TextOverflow.ellipsis),
          ]),
        ),
        const SizedBox(width: 4),
        GestureDetector(
          onTap: onInspect,
          behavior: HitTestBehavior.opaque,
          child: Column(children: [
            Text('Inspect', style: AppTextStyles.caps.copyWith(fontSize: 8, color: AppColors.grayText)),
            const Icon(Icons.chevron_right, size: 16, color: AppColors.grayText),
          ]),
        ),
      ]),
    );
  }
}
