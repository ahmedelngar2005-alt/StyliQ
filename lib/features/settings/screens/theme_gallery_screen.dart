import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:styliq/core/locale/app_strings.dart';
import 'package:styliq/core/theme/app_colors.dart';
import 'package:styliq/core/theme/app_text_styles.dart';
import 'package:styliq/core/theme/theme_cubit.dart';
import 'package:styliq/core/widgets/styliq_widgets.dart';
import 'package:styliq/features/settings/screens/theme_preview_screen.dart';

class ThemeGalleryScreen extends StatefulWidget {
  const ThemeGalleryScreen({super.key});

  @override
  State<ThemeGalleryScreen> createState() => _ThemeGalleryScreenState();
}

class _ThemeGalleryScreenState extends State<ThemeGalleryScreen> {
  late int _applied;
  late int _selected;

  @override
  void initState() {
    super.initState();
    _applied = context.read<ThemeCubit>().state;
    _selected = _applied;
  }

  Future<void> _openPreview() async {
    final applied = await Navigator.of(context)
        .push<bool>(MaterialPageRoute(builder: (_) => const ThemePreviewScreen()));
    if (applied == true && mounted) {
      setState(() { _applied = 1; _selected = 1; });
      if (mounted) context.read<ThemeCubit>().setTheme(1);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final themes = [
      (l10n.tr('Minimal Beige', 'بيج هادئ'), l10n.tr('Active', 'نشط'), l10n.tr('Editorial Quiet Luxury', 'فخامة هادئة'), const Color(0xFFF7EFE6), const Color(0xFFD5BD9D), const Color(0xFF1C1B18)),
      (l10n.tr('Cute Pink', 'وردي ناعم'), l10n.tr('Atelier Edition', 'نسخة الأتيليه'), l10n.tr('Feminine Haute Couture', 'أناقة أنثوية ناعمة'), const Color(0xFFFCEAF1), const Color(0xFFF8C8DC), const Color(0xFF684653)),
      (l10n.tr('Sage Green', 'أخضر حكيم'), l10n.tr('Botanical', 'نباتي'), l10n.tr('Organic Linen Mood', 'مزاج الكتان الطبيعي'), const Color(0xFFEFF3EA), const Color(0xFFA9BD9F), const Color(0xFF3C4A36)),
      (l10n.tr('Soft Lavender', 'لافندر هادئ'), l10n.tr('Ethereal', 'أثيري'), l10n.tr('Calm & Velvet Luster', 'هدوء وبريق مخملي'), const Color(0xFFF1EEF8), const Color(0xFFC9BFE3), const Color(0xFF4E4664)),
      (l10n.tr('Rose Blush', 'وردي دافئ'), l10n.tr('Romantic', 'رومانسي'), l10n.tr('Dusty Velvet Accent', 'لمسة مخملية دافئة'), const Color(0xFFF9EFEA), const Color(0xFFDDB0A4), const Color(0xFF6B463E)),
      (l10n.tr('Ocean Blue', 'أزرق محيطي'), l10n.tr('Serene', 'هادئ'), l10n.tr('Riviera Sartorial Mood', 'أناقة الريفييرا'), const Color(0xFFEBF2F6), const Color(0xFFA8C4D8), const Color(0xFF2E4456)),
      (l10n.tr('Classic Dark', 'كلاسيكي داكن'), l10n.tr('Champagne Accents', 'لمسات شامبين'), l10n.tr('Nocturne Atelier', 'أتيليه ليلي'), const Color(0xFF2A2622), const Color(0xFF6B5B40), const Color(0xFFE8D9BE)),
      (l10n.tr('Pure White', 'أبيض نقي'), l10n.tr('Alabaster', 'مرمري'), l10n.tr('Architectural Clean', 'نقاء معماري'), const Color(0xFFFFFFFF), const Color(0xFFE4E2DC), const Color(0xFF232323)),
      (l10n.tr('Midnight Black', 'أسود ليلي'), l10n.tr('True OLED', 'تباين عالٍ'), l10n.tr('High-Contrast Noir', 'أسود أنيق'), const Color(0xFF000000), const Color(0xFF3A3A3A), const Color(0xFFEDEAE3)),
      (l10n.tr('Automatic / System', 'تلقائي / النظام'), l10n.tr('Dynamic', 'ديناميكي'), l10n.tr('Circadian Adaptive Cycle', 'تكيّف مع النظام'), const Color(0xFFF7EFE6), const Color(0xFF2A2622), const Color(0xFFD5BD9D)),
    ];

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          children: [
            Row(
              children: [
                const BackCircle(),
                Expanded(
                  child: Center(
                    child: Text(l10n.tr('Atelier Settings', 'إعدادات الأتيليه'),
                        style: l10n.style(AppTextStyles.bodyStrong)),
                  ),
                ),
                const LanguageToggle(compact: true),
                const SizedBox(width: 8),
                const AvatarButton(radius: 16),
              ],
            ),
            const SizedBox(height: 16),
            ChipPill(label: l10n.tr('ATELIER AESTHETICS', 'جماليات الأتيليه')),
            const SizedBox(height: 12),
            Text(l10n.tr('Curate Your Atelier Atmosphere', 'اختر أجواء الأتيليه الخاصة بك'),
                style: l10n.style(AppTextStyles.displayMedium)),
            const SizedBox(height: 6),
            Text(
              l10n.tr(
                'Select a visual mood that reflects your sartorial energy. Themes seamlessly adjust canvas, card surfaces, and digital drape accents.',
                'اختر طابعاً بصرياً يعكس ذوقك. تعدّل السمات الخلفية والأسطح بسلاسة.',
              ),
              style: l10n.style(AppTextStyles.body),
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
                _MiniPreview(bg: themes[_applied].$4, mid: themes[_applied].$5, fg: themes[_applied].$6),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(themes[_applied].$1, style: l10n.style(AppTextStyles.bodyStrong)),
                    const SizedBox(height: 2),
                    Text(l10n.tr('Live Palette Synchronized', 'تمت مزامنة الألوان الحية'),
                        style: l10n.style(AppTextStyles.body.copyWith(fontSize: 11))),
                  ]),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                  decoration: BoxDecoration(color: AppColors.camelLight, borderRadius: BorderRadius.circular(12)),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Container(width: 6, height: 6, decoration: const BoxDecoration(color: AppColors.bronze, shape: BoxShape.circle)),
                    const SizedBox(width: 5),
                    Text(l10n.tr('Applied', 'مُطبّق'), style: l10n.caps.copyWith(fontSize: 9)),
                  ]),
                ),
              ]),
            ),
            const SizedBox(height: 14),
            for (final (i, t) in themes.indexed) ...[
              GestureDetector(
                onTap: () => setState(() => _selected = i),
                child: _ThemeRow(
                  name: t.$1, tag: t.$2, tagline: t.$3, bg: t.$4, mid: t.$5, fg: t.$6, active: i == _applied,
                  selected: i == _selected,
                  onInspect: i == 1
                      ? _openPreview
                      : () => ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(l10n.tr(
                              'Demo: the live canvas preview is built for the Cute Pink theme only.',
                              'تجريبي: المعاينة الحية الكاملة مبنية لسمة الوردي الناعم فقط.',
                            ))),
                          ),
                ),
              ),
              const SizedBox(height: 10),
            ],
            const SizedBox(height: 10),
            PillButton(
              label: l10n.tr('Apply Theme', 'تطبيق السمة'),
              onPressed: () {
                setState(() => _applied = _selected);
                context.read<ThemeCubit>().setTheme(_selected);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.tr('${themes[_selected].$1} applied.', 'تم تطبيق سمة ${themes[_selected].$1}.'))),
                );
              },
            ),
            const SizedBox(height: 14),
            Center(
              child: GestureDetector(
                onTap: _openPreview,
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(Icons.visibility_outlined, size: 15, color: AppColors.ink),
                  const SizedBox(width: 6),
                  Text(l10n.tr('Preview Theme on Live Canvas', 'معاينة السمة على الشاشة الحية'),
                      style: l10n.style(AppTextStyles.link.copyWith(decoration: TextDecoration.none))),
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
    final l10n = AppL10n.of(context);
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
              Flexible(child: Text(name, style: l10n.style(AppTextStyles.bodyStrong.copyWith(fontSize: 13)), overflow: TextOverflow.ellipsis)),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(color: AppColors.cream, borderRadius: BorderRadius.circular(10)),
                child: Text(tag, style: l10n.caps.copyWith(fontSize: 8)),
              ),
              if (active) ...[
                const SizedBox(width: 4),
                const Icon(Icons.check_circle, size: 15, color: AppColors.ink),
              ],
            ]),
            const SizedBox(height: 3),
            Text(tagline, style: l10n.style(AppTextStyles.body.copyWith(fontSize: 11)), overflow: TextOverflow.ellipsis),
          ]),
        ),
        const SizedBox(width: 4),
        GestureDetector(
          onTap: onInspect,
          behavior: HitTestBehavior.opaque,
          child: Column(children: [
            Text(l10n.tr('Inspect', 'معاينة'), style: l10n.caps.copyWith(fontSize: 8, color: AppColors.grayText)),
            const Icon(Icons.arrow_forward_ios, size: 12, color: AppColors.grayText),
          ]),
        ),
      ]),
    );
  }
}
