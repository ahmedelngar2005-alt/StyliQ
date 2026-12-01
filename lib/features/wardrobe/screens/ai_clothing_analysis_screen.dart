import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../../../core/locale/app_strings.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/styliq_colors.dart';
import '../../../core/widgets/styliq_widgets.dart';
import '../cubit/wardrobe_cubit.dart';

/// AI Clothing Analysis — Figma node 2-7452.
/// Displays scanned/selected photo, editable garment properties, and persists
/// the new piece directly into SQLite + local image storage.
class AiClothingAnalysisScreen extends StatefulWidget {
  const AiClothingAnalysisScreen({
    super.key,
    this.stagedImageBytes,
    this.manualEntry = false,
  });

  final Uint8List? stagedImageBytes;
  final bool manualEntry;

  @override
  State<AiClothingAnalysisScreen> createState() =>
      _AiClothingAnalysisScreenState();
}

class _AiClothingAnalysisScreenState extends State<AiClothingAnalysisScreen> {
  String _name = 'Ivory Cotton Tee';
  String _categorySlug = 'tops';
  final String _itemType = 'Cotton Tee';
  String _colorName = 'Ivory White';
  String _secondaryColor = 'Neutral Studio Backdrop';
  String _pattern = 'Solid Knit';
  String _material = '100% Organic Cotton';
  final String _brand = 'Atelier Line';
  String _size = 'M';
  String _style = 'Clean Minimalist / Casual';
  String _season = 'All-Season';
  String _occasion = 'Weekend Casual, Everyday';
  bool _saving = false;

  Future<void> _editField({
    required AppL10n l10n,
    required String title,
    required String currentValue,
    required ValueChanged<String> onChanged,
  }) async {
    final controller = TextEditingController(text: currentValue);
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: TextField(controller: controller, autofocus: true),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(l10n.tr('Cancel', 'إلغاء')),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(controller.text.trim()),
            child: Text(l10n.tr('Save', 'حفظ')),
          ),
        ],
      ),
    );
    controller.dispose();
    if (result != null && result.isNotEmpty && mounted) {
      setState(() => onChanged(result));
    }
  }

  Future<void> _pickCategory(AppL10n l10n) async {
    final options = [
      ('tops', l10n.tr('Tops', 'علوي')),
      ('outerwear', l10n.tr('Outerwear', 'معاطف')),
      ('bottoms', l10n.tr('Bottoms', 'سفلي')),
      ('dresses', l10n.tr('Dresses', 'فساتين')),
      ('shoes', l10n.tr('Shoes', 'أحذية')),
      ('bags', l10n.tr('Bags', 'حقائب')),
      ('accessories', l10n.tr('Accessories', 'إكسسوار')),
    ];
    final selected = await showDialog<String>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: Text(l10n.tr('Select Category', 'اختر الفئة')),
        children: [
          for (final (slug, label) in options)
            SimpleDialogOption(
              onPressed: () => Navigator.of(ctx).pop(slug),
              child: Text(label),
            ),
        ],
      ),
    );
    if (selected != null && mounted) {
      setState(() => _categorySlug = selected);
    }
  }

  Future<void> _saveToWardrobe(AppL10n l10n) async {
    if (_saving) return;
    setState(() => _saving = true);
    try {
      final cubit = maybeReadCubit<WardrobeCubit>(context);
      if (cubit != null) {
        await cubit.addItem(
          name: _name,
          categorySlug: _categorySlug,
          itemType: _itemType,
          colorName: _colorName,
          brand: _brand,
          size: _size,
          material: _material,
          pattern: _pattern,
          season: _season,
          style: _style,
          occasion: _occasion,
          imagePath: 'assets/images/wardrobe_blouse.jpg',
          isAssetImage: widget.stagedImageBytes == null,
          imageBytes: widget.stagedImageBytes,
        );
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.tr(
            'Garment saved to your wardrobe.',
            'تم حفظ القطعة في خزانتك.',
          )),
        ),
      );
      Navigator.of(context).maybePop();
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c    = StyliQColors.of(context);
    return Scaffold(
      backgroundColor: c.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          children: [
            const SizedBox(height: 8),
            Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.of(context).maybePop(),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: c.card,
                      border: Border.all(color: c.border),
                    ),
                    child: Icon(Icons.arrow_back,
                        size: 18, color: c.textPrimary),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l10n.tr('AI Analysis', 'تحليل الذكاء'),
                    overflow: TextOverflow.ellipsis,
                    style: l10n.style(AppTextStyles.headlineSerif
                        .copyWith(fontSize: 21, color: c.textPrimary)),
                  ),
                ),
                const SizedBox(width: 8),
                const LanguageToggle(compact: true),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => Navigator.of(context).maybePop(),
                  child: Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: c.card,
                      border: Border.all(color: c.border),
                    ),
                    child: Icon(Icons.close, size: 16, color: c.textPrimary),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.circle, size: 7, color: c.accentStrong),
                const SizedBox(width: 5),
                Flexible(
                  child: Text(
                    l10n.tr('AI VISION ATELIER', 'رؤية أتيليه الذكاء'),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: l10n.caps.copyWith(color: c.accentStrong),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Scan image
            ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: SizedBox(
                height: (MediaQuery.sizeOf(context).width * 0.72)
                    .clamp(220.0, 310.0),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (widget.stagedImageBytes != null)
                      Image.memory(widget.stagedImageBytes!, fit: BoxFit.cover)
                    else
                      Image.asset('assets/images/wardrobe_blouse.jpg',
                          fit: BoxFit.cover),
                    // scan crosshair
                    Center(
                      child: Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: c.white.withValues(alpha: 0.9),
                            width: 1.4,
                          ),
                          color: Colors.black.withValues(alpha: 0.18),
                        ),
                        child: Icon(Icons.auto_awesome,
                            size: 20, color: c.white),
                      ),
                    ),
                    PositionedDirectional(
                      top: 12,
                      start: 12,
                      end: 12,
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: [
                          _ScanTag(lines: [
                            l10n.tr('FABRIC_DETECT:', 'كشف_القماش:'),
                            '99.2%',
                          ]),
                          _ScanTag(lines: [
                            l10n.tr('COLOR_CHROMA:', 'درجة_اللون:'),
                            l10n.tr('EXACT', 'دقيق'),
                          ]),
                        ],
                      ),
                    ),
                    PositionedDirectional(
                      bottom: 12,
                      start: 12,
                      end: 12,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: c.accentStrong,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.circle, size: 6, color: c.onAccent),
                                  const SizedBox(width: 5),
                                  Flexible(
                                    child: Text(
                                      'WEAVE_SCAN // ISO-940',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTextStyles.caps.copyWith(
                                          fontSize: 9.5, color: c.onAccent),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: c.card.withValues(alpha: 0.92),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Text(
                              '3000 DPI',
                              style: AppTextStyles.label.copyWith(
                                  fontSize: 11, color: c.textPrimary),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            // Analyzing card
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: c.surface,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.blur_circular,
                          size: 16, color: c.accentStrong),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          l10n.tr('StyliQ is analyzing your clothing...',
                              'يقوم StyliQ بتحليل قطعتك...'),
                          style: l10n.style(AppTextStyles.headlineSerif.copyWith(
                              fontSize: 15.5, color: c.textPrimary)),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        '78%',
                        style: AppTextStyles.headlineSerif
                            .copyWith(fontSize: 15.5, color: c.textPrimary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: 0.78,
                      minHeight: 6,
                      backgroundColor: c.border,
                      valueColor: AlwaysStoppedAnimation(c.accentStrong),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.auto_awesome,
                          size: 13, color: c.accentStrong),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          l10n.tr(
                            'Deconstructing weave, color harmony & capsule synergy',
                            'تحليل النسيج وتناغم الألوان وتوافق الكبسولة',
                          ),
                          style: l10n.style(AppTextStyles.body.copyWith(
                              fontSize: 12, color: c.textSecondary)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.tr('Demo simulation - no live AI connected',
                        'محاكاة تجريبية - لا يوجد اتصال حي بالذكاء الاصطناعي'),
                    style: l10n.style(AppTextStyles.label
                        .copyWith(fontSize: 10.5, color: c.textSecondary)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.tr('REAL-TIME AI DETECTION STREAM',
                        'بث الاكتشاف الذكي المباشر'),
                    style: l10n.caps
                        .copyWith(fontSize: 10.5, color: c.accentStrong),
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: c.chipBg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    l10n.tr('8 Properties\nSynthesized', '٨ خصائص\nتم استخراجها'),
                    textAlign: TextAlign.center,
                    style: l10n.style(AppTextStyles.label.copyWith(
                        fontSize: 10, color: c.chipText, height: 1.2)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            _PropertyRow(
              icon: Icons.label_outline,
              label: l10n.tr('Garment Name', 'اسم القطعة'),
              value: _name,
              confirmed: true,
              onTap: () => _editField(
                l10n: l10n,
                title: l10n.tr('Garment Name', 'اسم القطعة'),
                currentValue: _name,
                onChanged: (v) => _name = v,
              ),
            ),
            _PropertyRow(
              icon: Icons.checkroom,
              label: l10n.tr('Category', 'الفئة'),
              value: '$_categorySlug → $_itemType',
              confirmed: true,
              onTap: () => _pickCategory(l10n),
            ),
            _PropertyRow(
              icon: Icons.circle,
              label: l10n.tr('Main Color', 'اللون الرئيسي'),
              value: _colorName,
              confirmed: true,
              onTap: () => _editField(
                l10n: l10n,
                title: l10n.tr('Main Color', 'اللون الرئيسي'),
                currentValue: _colorName,
                onChanged: (v) => _colorName = v,
              ),
            ),
            _PropertyRow(
              icon: Icons.brush_outlined,
              label: l10n.tr('Secondary Color', 'اللون الثانوي'),
              value: _secondaryColor,
              confirmed: true,
              onTap: () => _editField(
                l10n: l10n,
                title: l10n.tr('Secondary Color', 'اللون الثانوي'),
                currentValue: _secondaryColor,
                onChanged: (v) => _secondaryColor = v,
              ),
            ),
            _PropertyRow(
              icon: Icons.texture,
              label: l10n.tr('Pattern', 'النقشة'),
              value: _pattern,
              confirmed: true,
              onTap: () => _editField(
                l10n: l10n,
                title: l10n.tr('Pattern', 'النقشة'),
                currentValue: _pattern,
                onChanged: (v) => _pattern = v,
              ),
            ),
            _PropertyRow(
              icon: Icons.settings_suggest_outlined,
              label: l10n.tr('Material', 'الخامة'),
              value: _material,
              confirmed: false,
              onTap: () => _editField(
                l10n: l10n,
                title: l10n.tr('Material', 'الخامة'),
                currentValue: _material,
                onChanged: (v) => _material = v,
              ),
            ),
            _PropertyRow(
              icon: Icons.straighten,
              label: l10n.tr('Brand & Size', 'الماركة والمقاس'),
              value: '$_brand • $_size',
              confirmed: false,
              onTap: () => _editField(
                l10n: l10n,
                title: l10n.tr('Size', 'المقاس'),
                currentValue: _size,
                onChanged: (v) => _size = v,
              ),
            ),
            _PropertyRow(
              icon: Icons.home_outlined,
              label: l10n.tr('Style Vibe', 'الطابع الأسلوبي'),
              value: _style,
              confirmed: false,
              onTap: () => _editField(
                l10n: l10n,
                title: l10n.tr('Style Vibe', 'الطابع الأسلوبي'),
                currentValue: _style,
                onChanged: (v) => _style = v,
              ),
            ),
            _PropertyRow(
              icon: Icons.wb_sunny_outlined,
              label: l10n.tr('Seasonality', 'الموسمية'),
              value: _season,
              confirmed: false,
              onTap: () => _editField(
                l10n: l10n,
                title: l10n.tr('Seasonality', 'الموسمية'),
                currentValue: _season,
                onChanged: (v) => _season = v,
              ),
            ),
            _PropertyRow(
              icon: Icons.calendar_month_outlined,
              label: l10n.tr('Occasions', 'المناسبات'),
              value: _occasion,
              confirmed: false,
              showDivider: false,
              onTap: () => _editField(
                l10n: l10n,
                title: l10n.tr('Occasions', 'المناسبات'),
                currentValue: _occasion,
                onChanged: (v) => _occasion = v,
              ),
            ),
            const SizedBox(height: 16),
            PillButton(
              label: _saving
                  ? l10n.tr('Saving…', 'جارٍ الحفظ…')
                  : l10n.tr('Save to Wardrobe', 'حفظ في الخزانة'),
              showArrow: true,
              onPressed: _saving ? null : () => _saveToWardrobe(l10n),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 50,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  backgroundColor: c.surface,
                  side: BorderSide(color: c.border),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25)),
                ),
                onPressed: () => Navigator.of(context).maybePop(),
                icon: Icon(Icons.cancel_outlined,
                    size: 16, color: c.textPrimary),
                label: Text(
                  l10n.tr('Cancel Analysis', 'إلغاء التحليل'),
                  style: l10n.style(AppTextStyles.button
                      .copyWith(color: c.textPrimary, fontSize: 13.5)),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: Text(
                l10n.tr(
                  'Encrypted wardrobe telemetry • Private vault preservation',
                  'بيانات خزانة مشفرة • حفظ آمن في الخزنة الخاصة',
                ),
                style: l10n.style(AppTextStyles.label
                    .copyWith(fontSize: 10.5, color: c.textSecondary)),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _ScanTag extends StatelessWidget {
  const _ScanTag({required this.lines});
  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c    = StyliQColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      decoration: BoxDecoration(
        color: c.card.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final l in lines)
            Text(
              l,
              style: l10n.caps.copyWith(fontSize: 8.5, color: c.textPrimary),
            ),
        ],
      ),
    );
  }
}

class _PropertyRow extends StatelessWidget {
  const _PropertyRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.confirmed,
    this.showDivider = true,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final bool confirmed;
  final bool showDivider;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c    = StyliQColors.of(context);
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 9),
            child: Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: c.surface,
                child: Icon(icon, size: 15, color: c.accentStrong),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: l10n.style(AppTextStyles.body
                          .copyWith(fontSize: 11, color: c.textSecondary)),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      value,
                      style: l10n.style(AppTextStyles.bodyStrong
                          .copyWith(fontSize: 14.5, color: c.textPrimary)),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: confirmed ? c.card : c.chipBg,
                  borderRadius: BorderRadius.circular(12),
                  border: confirmed ? Border.all(color: c.border) : null,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      confirmed ? Icons.check_circle : Icons.auto_awesome,
                      size: 11,
                      color: c.accentStrong,
                    ),
                    const SizedBox(width: 3),
                    Text(
                      confirmed
                          ? l10n.tr('Confirmed', 'مؤكّد')
                          : l10n.tr('Identified', 'محدّد'),
                      style: l10n.style(AppTextStyles.label
                          .copyWith(fontSize: 10, color: c.chipText)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        ),
        if (showDivider) Divider(height: 1, color: c.border),
      ],
    );
  }
}
