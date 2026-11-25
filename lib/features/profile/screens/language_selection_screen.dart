import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/locale/app_strings.dart';
import '../../../core/locale/locale_cubit.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/styliq_widgets.dart';

/// Language Selection — Figma node 2-4322.
/// Wired to LocaleCubit for full EN / AR directionality and strings.
class LanguageSelectionScreen extends StatelessWidget {
  const LanguageSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final isArabic = l10n.isArabic;
    return Scaffold(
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
                    width: 40, height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      border: Border.all(color: AppColors.border),
                    ),
                    child: const Icon(Icons.arrow_back, size: 18),
                  ),
                ),
                const Expanded(child: Center(child: StyliQLogo(size: 20))),
                GestureDetector(
                  onTap: () => Navigator.of(context).maybePop(),
                  child: Container(
                    width: 40, height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      border: Border.all(color: AppColors.border),
                    ),
                    child: const Icon(Icons.close, size: 17),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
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
                      const Icon(Icons.auto_awesome, size: 13, color: AppColors.bronze),
                      const SizedBox(width: 6),
                      Text(
                        l10n.tr('LOCALE PREFERENCES', 'تفضيلات اللغة'),
                        style: l10n.caps.copyWith(color: AppColors.bronze),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              l10n.tr('Select Your Language', 'اختر لغتك'),
              style: l10n.style(AppTextStyles.headlineSerif.copyWith(fontSize: 28)),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.tr(
                'Customize your StyliQ experience. You can switch between English and Arabic anytime in settings or the top header.',
                'خصّص تجربتك في StyliQ. يمكنك التبديل بين الإنجليزية والعربية في أي وقت من الإعدادات أو الشريط العلوي.',
              ),
              style: l10n.style(AppTextStyles.body.copyWith(fontSize: 13, color: AppColors.body, height: 1.45)),
            ),
            const SizedBox(height: 16),
            _LanguageCard(
              selected: !isArabic,
              badge: 'Aa',
              title: 'English',
              subtitle: l10n.tr('Default (Left to Right)', 'الافتراضية (من اليسار إلى اليمين)'),
              previewLabel: 'LIVE PREVIEW',
              previewTitle: 'Curated Atelier Capsules',
              previewBody:
                  'Precision styling attuned to your seasonal silhouette and aesthetic sensibility.',
              onTap: () => context.read<LocaleCubit>().setArabic(false),
            ),
            const SizedBox(height: 12),
            _LanguageCard(
              selected: isArabic,
              badge: 'ض',
              title: 'العربية',
              subtitle: 'تجربة كاملة من اليمين إلى اليسار (RTL)',
              previewLabel: 'معاينة حية للمظهر',
              previewTitle: 'تشكيلات راقية مصممة لك',
              previewBody:
                  'تنسيق ذكي فائق الدقة ينسجم مع أناقتك الفريدة وينبض ذوقك في كل مناسبة.',
              rtlPreview: true,
              onTap: () => context.read<LocaleCubit>().setArabic(true),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.cream,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CircleAvatar(
                    radius: 16,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.settings_outlined, size: 15, color: AppColors.bronze),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.tr('Native Typographic Rhythm', 'إيقاع طباعي أصيل'),
                          style: l10n.style(AppTextStyles.bodyStrong.copyWith(fontSize: 14.5)),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          l10n.tr(
                            'StyliQ automatically adapts typography, layouts, and direction to provide an authentic native reading rhythm.',
                            'يتكيّف StyliQ تلقائياً مع الخطوط والتخطيطات واتجاه القراءة لتقديم تجربة طبيعية ومريحة.',
                          ),
                          style: l10n.style(AppTextStyles.body.copyWith(fontSize: 12, color: AppColors.body, height: 1.4)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 54,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.ink,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(27)),
                ),
                onPressed: () => Navigator.of(context).maybePop(),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(l10n.tr('Save & Continue', 'حفظ ومتابعة'),
                        style: l10n.style(AppTextStyles.button.copyWith(color: Colors.white))),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward, size: 16, color: Colors.white),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            Center(
              child: Text(
                l10n.tr(
                  'Instant bi-directional synchronization active across all devices',
                  'المزامنة الفورية ثنائية الاتجاه مفعّلة عبر جميع الصفحات',
                ),
                style: l10n.style(AppTextStyles.label.copyWith(fontSize: 10.5, color: AppColors.hint)),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _LanguageCard extends StatelessWidget {
  const _LanguageCard({
    required this.selected,
    required this.badge,
    required this.title,
    required this.subtitle,
    required this.previewLabel,
    required this.previewTitle,
    required this.previewBody,
    required this.onTap,
    this.rtlPreview = false,
  });

  final bool selected;
  final String badge;
  final String title;
  final String subtitle;
  final String previewLabel;
  final String previewTitle;
  final String previewBody;
  final VoidCallback onTap;
  final bool rtlPreview;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: selected ? AppColors.ink : AppColors.border,
            width: selected ? 1.6 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 17,
                  backgroundColor: AppColors.cream,
                  child: Text(badge,
                      style: AppTextStyles.bodyStrong.copyWith(fontSize: 14)),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: AppTextStyles.bodyStrong.copyWith(fontSize: 15.5)),
                      Text(subtitle,
                          style: AppTextStyles.body.copyWith(fontSize: 11, color: AppColors.hint),
                          overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
                Container(
                  width: 24, height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: selected ? AppColors.ink : Colors.transparent,
                    border: Border.all(
                      color: selected ? AppColors.ink : AppColors.border,
                      width: 1.6,
                    ),
                  ),
                  child: selected
                      ? const Icon(Icons.check, size: 14, color: Colors.white)
                      : null,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.cream,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Directionality(
                textDirection: rtlPreview ? TextDirection.rtl : TextDirection.ltr,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.auto_awesome, size: 11, color: AppColors.bronze),
                        const SizedBox(width: 5),
                        Flexible(
                          child: Text(previewLabel,
                              style: AppTextStyles.caps.copyWith(fontSize: 9.5),
                              overflow: TextOverflow.ellipsis),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(previewTitle,
                        style: AppTextStyles.headlineSerif.copyWith(fontSize: 19)),
                    const SizedBox(height: 5),
                    Text(previewBody,
                        style: AppTextStyles.body.copyWith(fontSize: 12, color: AppColors.body, height: 1.45)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
