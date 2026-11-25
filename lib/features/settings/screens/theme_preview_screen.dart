import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:styliq/core/locale/app_strings.dart';
import 'package:styliq/core/theme/app_colors.dart';
import 'package:styliq/core/theme/app_text_styles.dart';
import 'package:styliq/core/theme/theme_cubit.dart';
import 'package:styliq/core/widgets/styliq_widgets.dart';

class ThemePreviewScreen extends StatelessWidget {
  const ThemePreviewScreen({super.key});

  static const _pink = Color(0xFFF8C8DC);
  static const _pinkSurface = Color(0xFFFCEAF1);
  static const _pinkAccent = Color(0xFFE88EAE);
  static const _pinkText = Color(0xFF684653);

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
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
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: _pinkSurface, borderRadius: BorderRadius.circular(20)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  const Icon(Icons.auto_awesome, size: 15, color: _pinkText),
                  const SizedBox(width: 6),
                  Text(l10n.tr('Previewing: Cute Pink Theme', 'معاينة: سمة الوردي الناعم'),
                      style: l10n.style(AppTextStyles.bodyStrong.copyWith(color: _pinkText))),
                ]),
                const SizedBox(height: 6),
                Text(
                  l10n.tr(
                    'Edition Floue — Experiencing how bespoke typography, micro-borders, and tailored cards adapt in real time.',
                    'تجربة فورية لتكيّف الخطوط والحدود الدقيقة والبطاقات المصممة في الوقت الفعلي.',
                  ),
                  style: l10n.style(AppTextStyles.body.copyWith(fontSize: 12, color: _pinkText)),
                ),
              ]),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppColors.cream,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(children: [
                _seg(l10n, l10n.tr('Home', 'الرئيسية'), true),
                _seg(l10n, l10n.tr('Wardrobe', 'الخزانة'), false),
                _seg(l10n, l10n.tr('Profile', 'حسابي'), false),
                _seg(l10n, l10n.tr('Settings', 'الإعدادات'), false),
              ]),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _pinkSurface,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: _pink),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(l10n.tr('BESPOKE ATELIER', 'أتيليه مخصص'),
                    style: l10n.caps.copyWith(color: _pinkAccent, fontSize: 9)),
                const SizedBox(height: 4),
                Row(children: [
                  Text(l10n.tr('Morning, Alex', 'صباح الخير، أليكس'),
                      style: l10n.style(AppTextStyles.headlineSerif.copyWith(color: _pinkText))),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                    decoration: BoxDecoration(color: _pink, borderRadius: BorderRadius.circular(12)),
                    child: Text(l10n.tr('Floue Vibe', 'طابع ناعم'),
                        style: l10n.caps.copyWith(fontSize: 8, color: _pinkText)),
                  ),
                ]),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(18)),
                  child: Row(children: [
                    const ArchImage(asset: 'assets/images/wardrobe_coat.jpg', width: 52, height: 64, circular: true),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(l10n.tr("TODAY'S PICK", 'اختيار اليوم'),
                            style: l10n.caps.copyWith(fontSize: 8, color: _pinkAccent)),
                        Text(l10n.tr('Utility Coat & Knit', 'معطف عملي وكنزة محبوكة'),
                            style: l10n.style(AppTextStyles.bodyStrong.copyWith(color: _pinkText, fontSize: 13))),
                        Text(l10n.tr('98% Match • Paris Atelier', 'تطابق ٩٨٪ • أتيليه باريس'),
                            style: l10n.style(AppTextStyles.body.copyWith(fontSize: 11, color: _pinkText))),
                      ]),
                    ),
                  ]),
                ),
                const SizedBox(height: 10),
                Row(children: [
                  Expanded(child: _miniStat(l10n, l10n.tr('Palette Sync', 'مزامنة الألوان'), l10n.tr('Blush / Taupe', 'وردي / رمادي دافئ'))),
                  const SizedBox(width: 8),
                  Expanded(child: _miniStat(l10n, l10n.tr('Stylist Bot', 'المساعد الذكي'), l10n.tr('Active', 'نشط'))),
                ]),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity, height: 48,
                  child: DecoratedBox(
                    decoration: BoxDecoration(color: _pinkText, borderRadius: BorderRadius.circular(26)),
                    child: Center(
                      child: Text(l10n.tr('Generate Ensemble →', 'أنشئ الإطلالة ←'),
                          style: l10n.style(AppTextStyles.button.copyWith(fontSize: 14))),
                    ),
                  ),
                ),
              ]),
            ),
            const SizedBox(height: 16),
            Row(children: [
              Text(l10n.tr('Palette Breakdown', 'تفصيل لوحة الألوان'),
                  style: l10n.style(AppTextStyles.bodyStrong.copyWith(fontSize: 16))),
              const Spacer(),
              Text(l10n.tr('TONAL MAP', 'خريطة الدرجات'), style: l10n.caps.copyWith(fontSize: 9)),
            ]),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(children: [
                _toneRow(l10n, l10n.tr('Primary', 'الأساسي'), '#F8C8DC', _pink),
                const SizedBox(height: 8),
                _toneRow(l10n, l10n.tr('Surface', 'السطح'), '#FCEAF1', _pinkSurface),
                const SizedBox(height: 8),
                _toneRow(l10n, l10n.tr('Accent', 'التمييز'), '#E88EAE', _pinkAccent),
                const SizedBox(height: 8),
                _toneRow(l10n, l10n.tr('Text', 'النص'), '#684653', _pinkText),
              ]),
            ),
            const SizedBox(height: 12),
            Row(children: [
              const Icon(Icons.check_circle_outline, size: 16, color: AppColors.bronze),
              const SizedBox(width: 6),
              Text(l10n.tr('AA Contrast Ratio Approved 4.8:1', 'نسبة التباين معتمدة AA 4.8:1'),
                  style: l10n.style(AppTextStyles.label.copyWith(fontSize: 12, color: AppColors.bronze))),
            ]),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity, height: 56,
              child: Material(
                color: _pinkText,
                borderRadius: BorderRadius.circular(32),
                child: InkWell(
                  onTap: () {
                    context.read<ThemeCubit>().setTheme(1);
                    Navigator.of(context).pop(true);
                  },
                  borderRadius: BorderRadius.circular(32),
                  child: Center(
                    child: Text(l10n.tr('Apply Cute Pink Theme ✓', 'تطبيق سمة الوردي الناعم ✓'),
                        style: l10n.style(AppTextStyles.button)),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Center(child: GestureDetector(
              onTap: () => Navigator.of(context).pop(false),
              child: Text(l10n.tr('Cancel & Keep Minimal Beige', 'إلغاء والإبقاء على البيج الهادئ'),
                  style: l10n.style(AppTextStyles.link.copyWith(decoration: TextDecoration.none))),
            )),
          ],
        ),
      ),
    );
  }

  Widget _seg(AppL10n l10n, String label, bool active) => Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(
            color: active ? AppColors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Text(label, textAlign: TextAlign.center,
              style: l10n.style(AppTextStyles.label.copyWith(fontSize: 12, color: active ? AppColors.ink : AppColors.grayText))),
        ),
      );

  Widget _miniStat(AppL10n l10n, String k, String v) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
        decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(14)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(k, style: l10n.caps.copyWith(fontSize: 8, color: _pinkAccent)),
          const SizedBox(height: 2),
          Text(v, style: l10n.style(AppTextStyles.label.copyWith(fontSize: 12, color: _pinkText))),
        ]),
      );

  Widget _toneRow(AppL10n l10n, String name, String hex, Color c) => Row(children: [
        Container(width: 18, height: 18, decoration: BoxDecoration(color: c, shape: BoxShape.circle, border: Border.all(color: AppColors.border))),
        const SizedBox(width: 10),
        Expanded(child: Text(name, style: l10n.style(AppTextStyles.label.copyWith(fontSize: 13)))),
        Text(hex, style: AppTextStyles.caps.copyWith(fontSize: 10, color: AppColors.grayText)),
      ]);
}
