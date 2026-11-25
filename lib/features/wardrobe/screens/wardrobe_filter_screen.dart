import 'package:flutter/material.dart';
import 'package:styliq/core/theme/app_colors.dart';
import 'package:styliq/core/theme/app_text_styles.dart';
import 'package:styliq/core/widgets/styliq_widgets.dart';

class WardrobeFilterScreen extends StatefulWidget {
  const WardrobeFilterScreen({super.key});

  @override
  State<WardrobeFilterScreen> createState() => _WardrobeFilterScreenState();
}

class _WardrobeFilterScreenState extends State<WardrobeFilterScreen> {
  static const _defaults = ['Outerwear', 'Camel Tan', 'Autumn / Winter', 'Charcoal'];
  List<String> _params = List.of(_defaults);
  String _category = 'Outerwear';
  Set<String> _colors = {'Camel Tan', 'Charcoal'};
  String _season = 'Autumn /\nWinter';
  Set<String> _fabrics = {'Virgin Wool'};
  String _archetype = 'Quiet Luxury';
  String _sort = 'Newest Archived';

  void _clearAll() => setState(() {
        _params = [];
        _category = 'All';
        _colors = {};
        _season = '';
        _fabrics = {};
        _archetype = '';
        _sort = '';
      });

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
                Expanded(child: Center(child: Text('Wardrobe Filter', style: AppTextStyles.bodyStrong))),
                LanguageToggle(compact: true),
                SizedBox(width: 8),
                CircleAvatar(radius: 16, backgroundImage: AssetImage('assets/images/avatar.jpg')),
              ],
            ),
            const SizedBox(height: 16),
            Row(children: [
              const ChipPill(label: 'CURATION ENGINE', icon: Icons.tune),
              const Spacer(),
              GestureDetector(
                onTap: () => setState(() => _params = List.of(_defaults)),
                child: Row(children: [
                  const Icon(Icons.restart_alt, size: 14, color: AppColors.bronze),
                  const SizedBox(width: 4),
                  Text('RESET ALL', style: AppTextStyles.caps.copyWith(fontSize: 10)),
                ]),
              ),
            ]),
            const SizedBox(height: 14),
            const Text('Refine Wardrobe', style: AppTextStyles.displayMedium),
            const SizedBox(height: 6),
            const Text('Filter your private archive by composition, palette, and style archetype.', style: AppTextStyles.body),
            const SizedBox(height: 16),
            Row(children: [
              Text('ACTIVE PARAMETERS', style: AppTextStyles.caps),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(color: AppColors.camelLight, borderRadius: BorderRadius.circular(12)),
                child: Text('${_params.length} Applied', style: AppTextStyles.caps.copyWith(fontSize: 9)),
              ),
            ]),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8, runSpacing: 8,
              children: [
                for (final p in _params)
                  GestureDetector(onTap: () => setState(() => _params.remove(p)), child: _ParamChip(p)),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(children: [
                const ArchImage(asset: 'assets/images/wardrobe_coat.jpg', width: 54, height: 66, circular: true),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [
                      const Icon(Icons.auto_awesome, size: 11, color: AppColors.bronze),
                      const SizedBox(width: 4),
                      Text('ATELIER MATCH', style: AppTextStyles.caps.copyWith(fontSize: 9)),
                    ]),
                    const SizedBox(height: 3),
                    const Text('Tailored Double-Cashmere Overcoat', style: AppTextStyles.bodyStrong),
                    const SizedBox(height: 2),
                    Text('Matches 4 of your selected criteria', style: AppTextStyles.body.copyWith(fontSize: 11)),
                  ]),
                ),
                const Icon(Icons.chevron_right, size: 18, color: AppColors.grayText),
              ]),
            ),
            const SizedBox(height: 18),
            _SectionHead('Category', trailing: 'Single Select'),
            const SizedBox(height: 10),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final c in const ['All', 'Tops', 'Bottoms', 'Outerwear', 'Dresses'])
                GestureDetector(onTap: () => setState(() => _category = c), child: _SelectChip(c, selected: _category == c)),
            ]),
            const SizedBox(height: 18),
            _SectionHead('Color Palette', trailing: '${_colors.length} Selected'),
            const SizedBox(height: 10),
            for (final (pi, pair) in const [
              [('Camel Tan', Color(0xFFD5BD9D)), ('Ivory Cream', Color(0xFFF2EFE9))],
              [('Charcoal', Color(0xFF2B2B2B)), ('Deep Navy', Color(0xFF1F2A44))],
              [('Olive Noir', Color(0xFF4A4A38)), ('Burgundy', Color(0xFF6E2A3C))],
              [('Espresso Dark', Color(0xFF3B2A20)), ('Blush', Color(0xFFE7C4C4))],
            ].indexed) ...[
              if (pi > 0) const SizedBox(height: 8),
              Row(children: [
                for (final (i, c) in pair.indexed) ...[
                  if (i > 0) const SizedBox(width: 10),
                  Expanded(child: GestureDetector(
                    onTap: () => setState(() {
                      _colors.contains(c.$1) ? _colors.remove(c.$1) : _colors.add(c.$1);
                    }),
                    child: _ColorRow(c.$1, c.$2, checked: _colors.contains(c.$1)),
                  )),
                ],
              ]),
            ],
            const SizedBox(height: 18),
            _SectionHead('Seasonality Cycle'),
            const SizedBox(height: 10),
            Row(children: [
              for (final (i, s) in const ['Spring /\nSummer', 'Autumn /\nWinter', 'All-Season'].indexed) ...[
                if (i > 0) const SizedBox(width: 8),
                Expanded(child: GestureDetector(onTap: () => setState(() => _season = s), child: _SelectChip(s, selected: _season == s))),
              ],
            ]),
            const SizedBox(height: 18),
            _SectionHead('Fabric & Tactility', trailing: 'multiple allowed'),
            const SizedBox(height: 10),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final f in const ['Virgin Wool', 'Mulberry Silk', 'Cashmere', 'Structured Denim', 'Linen', 'Nappa Leather'])
                GestureDetector(
                  onTap: () => setState(() {
                    _fabrics.contains(f) ? _fabrics.remove(f) : _fabrics.add(f);
                  }),
                  child: _SelectChip((_fabrics.contains(f) ? '✓ ' : '') + f, selected: _fabrics.contains(f)),
                ),
            ]),
            const SizedBox(height: 18),
            _SectionHead('Style Archetype', trailing: 'Persona Filter'),
            const SizedBox(height: 10),
            for (final (pi, pair) in const [
              [('Minimal Classic', 'Essential silhouettes, noble basics.'), ('Parisian Chic', 'Effortless Rive Gauche tailoring.')],
              [('Modern Editorial', 'Structured avant-garde lines.'), ('Quiet Luxury', 'Noble raw materials, discreet logos.')],
            ].indexed) ...[
              if (pi > 0) const SizedBox(height: 10),
              Row(children: [
                for (final (i, a) in pair.indexed) ...[
                  if (i > 0) const SizedBox(width: 10),
                  Expanded(child: GestureDetector(
                    onTap: () => setState(() => _archetype = a.$1),
                    child: _ArchetypeCard(a.$1, a.$2, checked: _archetype == a.$1),
                  )),
                ],
              ]),
            ],
            const SizedBox(height: 18),
            _SectionHead('Sort Wardrobe Archive'),
            const SizedBox(height: 10),
            for (final s in const ['Newest Archived', 'Most Styled Outfits', 'Least Worn (Circulation)', 'Thermal Insulation Index'])
              GestureDetector(onTap: () => setState(() => _sort = s), child: _SortRow(s, selected: _sort == s)),
            const SizedBox(height: 20),
            PillButton(label: 'Show 14 Filtered Pieces', showArrow: true, onPressed: () => Navigator.of(context).maybePop(_params)),
            const SizedBox(height: 14),
            Center(child: GestureDetector(
              onTap: _clearAll,
              child: Text('CLEAR ALL FILTERS', style: AppTextStyles.caps.copyWith(fontSize: 10, decoration: TextDecoration.underline)),
            )),
          ],
        ),
      ),
    );
  }
}

class _SectionHead extends StatelessWidget {
  const _SectionHead(this.title, {this.trailing});
  final String title;
  final String? trailing;
  @override
  Widget build(BuildContext context) => Row(children: [
        Text(title, style: AppTextStyles.bodyStrong.copyWith(fontSize: 16)),
        const Spacer(),
        if (trailing != null) Text(trailing!, style: AppTextStyles.caps.copyWith(fontSize: 9, color: AppColors.grayText)),
      ]);
}

class _ParamChip extends StatelessWidget {
  const _ParamChip(this.label);
  final String label;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
        decoration: BoxDecoration(color: AppColors.ink, borderRadius: BorderRadius.circular(20)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          if (label == 'Camel Tan') ...[
            Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.camel, shape: BoxShape.circle)),
            const SizedBox(width: 6),
          ],
          Text(label, style: AppTextStyles.label.copyWith(color: AppColors.white, fontSize: 12)),
          const SizedBox(width: 6),
          const Icon(Icons.close, size: 13, color: AppColors.white),
        ]),
      );
}

class _SelectChip extends StatelessWidget {
  const _SelectChip(this.label, {this.selected = false});
  final String label;
  final bool selected;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? AppColors.ink : AppColors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: selected ? AppColors.ink : AppColors.border),
        ),
        child: Text(label, textAlign: TextAlign.center,
            style: AppTextStyles.label.copyWith(fontSize: 12, color: selected ? AppColors.white : AppColors.ink)),
      );
}

class _ColorRow extends StatelessWidget {
  const _ColorRow(this.name, this.color, {this.checked = false});
  final String name;
  final Color color;
  final bool checked;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(children: [
          Container(width: 16, height: 16, decoration: BoxDecoration(color: color, shape: BoxShape.circle, border: Border.all(color: AppColors.border))),
          const SizedBox(width: 8),
          Expanded(child: Text(name, style: AppTextStyles.label.copyWith(fontSize: 12), overflow: TextOverflow.ellipsis)),
          Icon(checked ? Icons.check_circle : Icons.radio_button_off, size: 17, color: checked ? AppColors.ink : AppColors.border),
        ]),
      );
}

class _ArchetypeCard extends StatelessWidget {
  const _ArchetypeCard(this.title, this.sub, {this.checked = false});
  final String title;
  final String sub;
  final bool checked;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: checked ? AppColors.ink : AppColors.border, width: checked ? 1.4 : 1),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(child: Text(title, style: AppTextStyles.bodyStrong.copyWith(fontSize: 13))),
            Icon(checked ? Icons.check_circle : Icons.radio_button_off, size: 16, color: checked ? AppColors.ink : AppColors.border),
          ]),
          const SizedBox(height: 4),
          Text(sub, style: AppTextStyles.body.copyWith(fontSize: 11)),
        ]),
      );
}

class _SortRow extends StatelessWidget {
  const _SortRow(this.label, {this.selected = false});
  final String label;
  final bool selected;
  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: selected ? AppColors.ink : AppColors.border, width: selected ? 1.3 : 1),
        ),
        child: Row(children: [
          Expanded(child: Text(label, style: AppTextStyles.label.copyWith(fontSize: 13))),
          Icon(selected ? Icons.radio_button_checked : Icons.radio_button_off, size: 18, color: selected ? AppColors.ink : AppColors.border),
        ]),
      );
}
