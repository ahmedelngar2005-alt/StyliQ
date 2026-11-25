import 'package:flutter/material.dart';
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
  String _climate = 'Balanced\nStructure';
  String _silhouette = 'Relaxed\nTailored';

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
                Expanded(child: Center(child: Text('Outfit Preferences', style: AppTextStyles.bodyStrong))),
                LanguageToggle(compact: true),
              ],
            ),
            const SizedBox(height: 16),
            Row(children: [
              Text('STEP 2 OF 4', style: AppTextStyles.caps.copyWith(fontSize: 9)),
              const Spacer(),
              const ChipPill(label: 'FW24 Mood Matrix'),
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
                const Text('Warm Minimalism', style: AppTextStyles.headlineSerif),
                const SizedBox(height: 4),
                Text('Sculptural silhouettes, raw fabrics and quiet champagne tones.',
                    style: AppTextStyles.body.copyWith(fontSize: 12)),
              ]),
            ),
            const SizedBox(height: 18),
            const _Head('Style Archetype'),
            const SizedBox(height: 10),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final a in const ['Minimal Classic', 'Old Money / Quiet Luxury', 'Parisian Chic', 'Relaxed Casual', 'Avant-Garde Editorial'])
                GestureDetector(
                  onTap: () => setState(() {
                    _archetypes.contains(a) ? _archetypes.remove(a) : _archetypes.add(a);
                  }),
                  child: _SelChip((_archetypes.contains(a) ? '✓ ' : '') + a, selected: _archetypes.contains(a)),
                ),
            ]),
            const SizedBox(height: 18),
            const _Head('Color Palette Harmony', trailing: 'Neutral Tones Extracted'),
            const SizedBox(height: 10),
            Row(children: [
              for (final (i, t) in const [('Camel', '#D8B894', Color(0xFFD8B894)), ('Ivory', '#F2EFE9', Color(0xFFF2EFE9)), ('Charcoal', '#191919', Color(0xFF191919)), ('Olive', '#5B5B46', Color(0xFF5B5B46))].indexed) ...[
                if (i > 0) const SizedBox(width: 8),
                Expanded(child: GestureDetector(
                  onTap: () => setState(() {
                    _tones.contains(t.$1) ? _tones.remove(t.$1) : _tones.add(t.$1);
                  }),
                  child: _ToneCard(t.$1, t.$2, t.$3, checked: _tones.contains(t.$1)),
                )),
              ],
            ]),
            const SizedBox(height: 8),
            Row(children: [
              const Icon(Icons.block, size: 13, color: AppColors.grayText),
              const SizedBox(width: 6),
              Text('Exclude neon & vibrant saturated tones (Synced)',
                  style: AppTextStyles.body.copyWith(fontSize: 11, color: AppColors.grayText)),
            ]),
            const SizedBox(height: 18),
            const _Head('Formality Level'),
            const SizedBox(height: 10),
            Row(children: [
              Expanded(child: GestureDetector(onTap: () => setState(() => _formality = 'Relaxed Casual'), child: _WideSel('Relaxed Casual', selected: _formality == 'Relaxed Casual'))),
              const SizedBox(width: 10),
              Expanded(child: GestureDetector(onTap: () => setState(() => _formality = 'Smart Casual'), child: _WideSel('Smart Casual', selected: _formality == 'Smart Casual'))),
            ]),
            const SizedBox(height: 18),
            const _Head('Climate & Rigidity'),
            const SizedBox(height: 10),
            Row(children: [
              Expanded(child: GestureDetector(onTap: () => setState(() => _climate = 'Maximum\nComfort'), child: _WideSel('Maximum\nComfort', icon: Icons.weekend_outlined, selected: _climate == 'Maximum\nComfort'))),
              const SizedBox(width: 10),
              Expanded(child: GestureDetector(onTap: () => setState(() => _climate = 'Balanced\nStructure'), child: _WideSel('Balanced\nStructure', icon: Icons.architecture, selected: _climate == 'Balanced\nStructure'))),
            ]),
            const SizedBox(height: 18),
            const _Head('Silhouette & Volume'),
            const SizedBox(height: 10),
            Row(children: [
              Expanded(child: GestureDetector(onTap: () => setState(() => _silhouette = 'Relaxed\nTailored'), child: _WideSel('Relaxed\nTailored', icon: Icons.checkroom, selected: _silhouette == 'Relaxed\nTailored'))),
              const SizedBox(width: 10),
              Expanded(child: GestureDetector(onTap: () => setState(() => _silhouette = 'Oversized\nLayering'), child: _WideSel('Oversized\nLayering', icon: Icons.layers_outlined, selected: _silhouette == 'Oversized\nLayering'))),
            ]),
            const SizedBox(height: 18),
            const _Head('Stylist AI Directives'),
            const SizedBox(height: 10),
            TextField(
              maxLines: 4,
              style: AppTextStyles.body,
              decoration: InputDecoration(
                hintText: 'e.g. Must pair well with chocolate suede boots; outdoor lunch on the Mayfair terrace…',
                hintStyle: AppTextStyles.body.copyWith(color: AppColors.hint, fontSize: 13),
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
              Text('AI adapts recommendations for footwear comfort',
                  style: AppTextStyles.body.copyWith(fontSize: 11, color: AppColors.grayText)),
            ]),
            const SizedBox(height: 20),
            PillButton(label: 'Continue to Weather & Items', showArrow: true, onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const WeatherScreen()));
            }),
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
  Widget build(BuildContext context) => Row(children: [
        Text(title, style: AppTextStyles.bodyStrong.copyWith(fontSize: 16)),
        const Spacer(),
        if (trailing != null) Text(trailing!, style: AppTextStyles.caps.copyWith(fontSize: 9, color: AppColors.grayText)),
      ]);
}

class _SelChip extends StatelessWidget {
  const _SelChip(this.label, {this.selected = false});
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
        child: Text(label, style: AppTextStyles.label.copyWith(fontSize: 12, color: selected ? AppColors.white : AppColors.ink)),
      );
}

class _ToneCard extends StatelessWidget {
  const _ToneCard(this.name, this.hex, this.color, {this.checked = false});
  final String name;
  final String hex;
  final Color color;
  final bool checked;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: checked ? AppColors.ink : AppColors.border, width: checked ? 1.2 : 1),
        ),
        child: Column(children: [
          Container(width: 20, height: 20, decoration: BoxDecoration(color: color, shape: BoxShape.circle, border: Border.all(color: AppColors.border))),
          const SizedBox(height: 5),
          Text(name, style: AppTextStyles.label.copyWith(fontSize: 11), overflow: TextOverflow.ellipsis),
          Text(hex, style: AppTextStyles.caps.copyWith(fontSize: 8, color: AppColors.grayText)),
          if (checked) const Padding(padding: EdgeInsets.only(top: 3), child: Icon(Icons.check_circle, size: 13, color: AppColors.ink)),
        ]),
      );
}

class _WideSel extends StatelessWidget {
  const _WideSel(this.label, {this.icon, this.selected = false});
  final String label;
  final IconData? icon;
  final bool selected;
  @override
  Widget build(BuildContext context) => Container(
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
              style: AppTextStyles.label.copyWith(fontSize: 12, color: selected ? AppColors.white : AppColors.ink)),
        ]),
      );
}
