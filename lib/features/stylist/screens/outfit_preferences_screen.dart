import 'package:flutter/material.dart';
import 'package:styliq/core/locale/app_strings.dart';
import 'package:styliq/core/theme/app_colors.dart';
import 'package:styliq/core/theme/app_text_styles.dart';
import 'package:styliq/core/widgets/styliq_widgets.dart';
import 'package:styliq/features/stylist/screens/weather_screen.dart';

class OutfitPreferencesScreen extends StatefulWidget {
  const OutfitPreferencesScreen({super.key});

  @override
  State<OutfitPreferencesScreen> createState() => _OutfitPreferencesScreenState();
}

class _OutfitPreferencesScreenState extends State<OutfitPreferencesScreen> {
  final Set<String> _archetypes = {'Minimal Classic', 'Parisian Chic'};
  final Set<String> _tones = {'Camel', 'Ivory', 'Charcoal', 'Olive'};
  String _formality = 'Smart Casual';
  String _climate = 'Balanced';
  String _silhouette = 'Relaxed';

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final archetypes = [
      ('Minimal Classic', l10n.tr('Minimal Classic', 'كلاسيكي بسيط')),
      ('Old Money / Quiet Luxury', l10n.tr('Old Money / Quiet Luxury', 'فخامة هادئة')),
      ('Parisian Chic', l10n.tr('Parisian Chic', 'أناقة باريسية')),
      ('Relaxed Casual', l10n.tr('Relaxed Casual', 'كاجوال مريح')),
      ('Avant-Garde Editorial', l10n.tr('Avant-Garde Editorial', 'طليعي عصري')),
    ];
    final tones = [
      ('Camel', l10n.tr('Camel', 'جملي'), '#D8B894', const Color(0xFFD8B894)),
      ('Ivory', l10n.tr('Ivory', 'عاجي'), '#F2EFE9', const Color(0xFFF2EFE9)),
      ('Charcoal', l10n.tr('Charcoal', 'فحمي'), '#191919', const Color(0xFF191919)),
      ('Olive', l10n.tr('Olive', 'زيتي'), '#5B5B46', const Color(0xFF5B5B46)),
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
                    child: Text(l10n.tr('Outfit Preferences', 'تفضيلات الإطلالة'),
                        style: l10n.style(AppTextStyles.bodyStrong)),
                  ),
                ),
                const LanguageToggle(compact: true),
              ],
            ),
            const SizedBox(height: 16),
            Row(children: [
              Text(l10n.tr('STEP 2 OF 4', 'الخطوة ٢ من ٤'), style: l10n.caps.copyWith(fontSize: 9)),
              const Spacer(),
              ChipPill(label: l10n.tr('FW24 Mood Matrix', 'مصفوفة مزاج خريف وشتاء')),
            ]),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(l10n.tr('Warm Minimalism', 'بساطة دافئة'), style: l10n.style(AppTextStyles.headlineSerif)),
                const SizedBox(height: 4),
                Text(
                  l10n.tr(
                    'Sculptural silhouettes, raw fabrics and quiet champagne tones.',
                    'قصّات انسيابية، أقمشة طبيعية ودرجات شامبين هادئة.',
                  ),
                  style: l10n.style(AppTextStyles.body.copyWith(fontSize: 12)),
                ),
              ]),
            ),
            const SizedBox(height: 18),
            _Head(l10n.tr('Style Archetype', 'الطابع الأسلوبي')),
            const SizedBox(height: 10),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final (key, label) in archetypes)
                GestureDetector(
                  onTap: () => setState(() {
                    _archetypes.contains(key) ? _archetypes.remove(key) : _archetypes.add(key);
                  }),
                  child: _SelChip((_archetypes.contains(key) ? '✓ ' : '') + label, selected: _archetypes.contains(key)),
                ),
            ]),
            const SizedBox(height: 18),
            _Head(l10n.tr('Color Palette Harmony', 'تناغم لوحة الألوان'),
                trailing: l10n.tr('Neutral Tones Extracted', 'درجات محايدة مختارة')),
            const SizedBox(height: 10),
            Row(children: [
              for (final (i, t) in tones.indexed) ...[
                if (i > 0) const SizedBox(width: 8),
                Expanded(child: GestureDetector(
                  onTap: () => setState(() {
                    _tones.contains(t.$1) ? _tones.remove(t.$1) : _tones.add(t.$1);
                  }),
                  child: _ToneCard(t.$2, t.$3, t.$4, checked: _tones.contains(t.$1)),
                )),
              ],
            ]),
            const SizedBox(height: 8),
            Row(children: [
              const Icon(Icons.block, size: 13, color: AppColors.grayText),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  l10n.tr('Exclude neon & vibrant saturated tones (Synced)', 'استبعاد الألوان الفاقعة والنيون (متزامن)'),
                  style: l10n.style(AppTextStyles.body.copyWith(fontSize: 11, color: AppColors.grayText)),
                ),
              ),
            ]),
            const SizedBox(height: 18),
            _Head(l10n.tr('Formality Level', 'درجة الرسمية')),
            const SizedBox(height: 10),
            Row(children: [
              Expanded(child: GestureDetector(onTap: () => setState(() => _formality = 'Relaxed Casual'), child: _WideSel(l10n.tr('Relaxed Casual', 'كاجوال مريح'), selected: _formality == 'Relaxed Casual'))),
              const SizedBox(width: 10),
              Expanded(child: GestureDetector(onTap: () => setState(() => _formality = 'Smart Casual'), child: _WideSel(l10n.tr('Smart Casual', 'سمارت كاجوال'), selected: _formality == 'Smart Casual'))),
            ]),
            const SizedBox(height: 18),
            _Head(l10n.tr('Climate & Rigidity', 'الراحة والبنية')),
            const SizedBox(height: 10),
            Row(children: [
              Expanded(child: GestureDetector(onTap: () => setState(() => _climate = 'Comfort'), child: _WideSel(l10n.tr('Maximum\nComfort', 'أقصى\nراحة'), icon: Icons.weekend_outlined, selected: _climate == 'Comfort'))),
              const SizedBox(width: 10),
              Expanded(child: GestureDetector(onTap: () => setState(() => _climate = 'Balanced'), child: _WideSel(l10n.tr('Balanced\nStructure', 'توازن\nالهيكل'), icon: Icons.architecture, selected: _climate == 'Balanced'))),
            ]),
            const SizedBox(height: 18),
            _Head(l10n.tr('Silhouette & Volume', 'القصة والحجم')),
            const SizedBox(height: 10),
            Row(children: [
              Expanded(child: GestureDetector(onTap: () => setState(() => _silhouette = 'Relaxed'), child: _WideSel(l10n.tr('Relaxed\nTailored', 'مفصل\nمريح'), icon: Icons.checkroom, selected: _silhouette == 'Relaxed'))),
              const SizedBox(width: 10),
              Expanded(child: GestureDetector(onTap: () => setState(() => _silhouette = 'Oversized'), child: _WideSel(l10n.tr('Oversized\nLayering', 'طبقات\nواسعة'), icon: Icons.layers_outlined, selected: _silhouette == 'Oversized'))),
            ]),
            const SizedBox(height: 18),
            _Head(l10n.tr('Stylist AI Directives', 'توجيهات المنسّق الذكي')),
            const SizedBox(height: 10),
            TextField(
              maxLines: 4,
              style: l10n.style(AppTextStyles.body),
              decoration: InputDecoration(
                hintText: l10n.tr(
                  'e.g. Must pair well with chocolate suede boots; outdoor lunch on the Mayfair terrace…',
                  'مثال: يجب أن يتناسب مع بوت شمواه بني؛ غداء في الهواء الطلق…',
                ),
                hintStyle: l10n.style(AppTextStyles.body.copyWith(color: AppColors.hint, fontSize: 13)),
                filled: true, fillColor: AppColors.white,
                contentPadding: const EdgeInsets.all(16),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: const BorderSide(color: AppColors.ink, width: 1.2),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(children: [
              const Icon(Icons.auto_awesome, size: 13, color: AppColors.bronze),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  l10n.tr('AI adapts recommendations for footwear comfort', 'يكيف الذكاء الاصطناعي التوصيات لراحة الحذاء'),
                  style: l10n.style(AppTextStyles.body.copyWith(fontSize: 11, color: AppColors.grayText)),
                ),
              ),
            ]),
            const SizedBox(height: 20),
            PillButton(
              label: l10n.tr('Continue to Weather & Items', 'المتابعة إلى الطقس والقطع'),
              showArrow: true,
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (_) => const WeatherScreen()));
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _Head extends StatelessWidget {
  const _Head(this.title, {this.trailing});
  final String title;
  final String? trailing;
  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    return Row(children: [
      Text(title, style: l10n.style(AppTextStyles.bodyStrong.copyWith(fontSize: 16))),
      const Spacer(),
      if (trailing != null) Text(trailing!, style: l10n.caps.copyWith(fontSize: 9, color: AppColors.grayText)),
    ]);
  }
}

class _SelChip extends StatelessWidget {
  const _SelChip(this.label, {this.selected = false});
  final String label;
  final bool selected;
  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: selected ? AppColors.ink : AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: selected ? AppColors.ink : AppColors.border),
      ),
      child: Text(label, style: l10n.style(AppTextStyles.label.copyWith(fontSize: 12, color: selected ? AppColors.white : AppColors.ink))),
    );
  }
}

class _ToneCard extends StatelessWidget {
  const _ToneCard(this.name, this.hex, this.color, {this.checked = false});
  final String name;
  final String hex;
  final Color color;
  final bool checked;
  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: checked ? AppColors.ink : AppColors.border, width: checked ? 1.2 : 1),
      ),
      child: Column(children: [
        Container(width: 20, height: 20, decoration: BoxDecoration(color: color, shape: BoxShape.circle, border: Border.all(color: AppColors.border))),
        const SizedBox(height: 5),
        Text(name, style: l10n.style(AppTextStyles.label.copyWith(fontSize: 11)), overflow: TextOverflow.ellipsis),
        Text(hex, style: AppTextStyles.caps.copyWith(fontSize: 8, color: AppColors.grayText)),
        if (checked) const Padding(padding: EdgeInsets.only(top: 3), child: Icon(Icons.check_circle, size: 13, color: AppColors.ink)),
      ]),
    );
  }
}

class _WideSel extends StatelessWidget {
  const _WideSel(this.label, {this.icon, this.selected = false});
  final String label;
  final IconData? icon;
  final bool selected;
  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: selected ? AppColors.ink : AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: selected ? AppColors.ink : AppColors.border),
      ),
      child: Column(children: [
        if (icon != null) ...[
          Icon(icon, size: 20, color: selected ? AppColors.camelLight : AppColors.bronze),
          const SizedBox(height: 6),
        ],
        Text(label, textAlign: TextAlign.center,
            style: l10n.style(AppTextStyles.label.copyWith(fontSize: 12, color: selected ? AppColors.white : AppColors.ink))),
      ]),
    );
  }
}
