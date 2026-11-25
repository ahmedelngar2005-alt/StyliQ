import 'package:flutter/material.dart';
import '../../../core/locale/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/styliq_widgets.dart';

/// Welcome Screen (Figma: Welcome Screen, node 30-219).
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 8),
              const StyliQTopBar(showBack: false, trailing: LanguageToggle(compact: true)),
              const SizedBox(height: 20),
              SizedBox(
                height: 340,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        'assets/images/welcome_hero.jpg',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(color: AppColors.camel),
                      ),
                      PositionedDirectional(
                        top: 14, start: 14,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                          decoration: BoxDecoration(
                            color: AppColors.ivory.withValues(alpha: 0.9),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.auto_awesome, size: 13, color: AppColors.bronze),
                              const SizedBox(width: 6),
                              Text(l10n.tr('AI HAUTE ATELIER', 'أتيليه الذكاء الرفيع'), style: l10n.caps),
                            ],
                          ),
                        ),
                      ),
                      PositionedDirectional(
                        start: 18, bottom: 16, end: 18,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.tr('LOOK EDITION 01', 'إطلالة الإصدار ٠١'),
                              style: l10n.style(const TextStyle(
                                fontFamily: AppTextStyles.sans,
                                fontSize: 10,
                                letterSpacing: 2,
                                color: AppColors.camelLight,
                              )),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              l10n.tr('Neutral Fluid Tailoring', 'تفصيل هادئ وانسيابي محايد'),
                              style: l10n.style(const TextStyle(
                                fontFamily: AppTextStyles.serif,
                                fontSize: 22,
                                fontWeight: FontWeight.w600,
                                color: AppColors.white,
                              )),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 22),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(width: 16, child: Divider(thickness: 1, color: AppColors.camel)),
                  Flexible(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        l10n.tr('HAUTE PRECISION', 'دقة رفيعة المستوى'),
                        style: l10n.caps,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16, child: Divider(thickness: 1, color: AppColors.camel)),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                l10n.tr('Discover Your Personal Style', 'اكتشف أسلوبك الشخصي'),
                textAlign: TextAlign.center,
                style: l10n.style(AppTextStyles.displayMedium),
              ),
              const SizedBox(height: 10),
              Text(
                l10n.tr(
                  'Curated AI styling, smart wardrobe organization, and personalized daily looks tailored just for you.',
                  'تنسيق أزياء بالذكاء الاصطناعي، وتنظيم ذكي لخزانتك، وإطلالات يومية مخصصة لك وحدك.',
                ),
                textAlign: TextAlign.center,
                style: l10n.style(AppTextStyles.body),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(width: 18, height: 6, decoration: BoxDecoration(color: AppColors.ink, borderRadius: BorderRadius.circular(3))),
                  const SizedBox(width: 6),
                  const _Dot(), const SizedBox(width: 6), const _Dot(),
                ],
              ),
              const SizedBox(height: 18),
              PillButton(
                label: l10n.tr('Get Started', 'ابدأ الآن'),
                showArrow: true,
                onPressed: () => Navigator.of(context).pushNamed('/onboarding'),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    l10n.tr('Already have an account? ', 'لديك حساب بالفعل؟ '),
                    style: l10n.style(AppTextStyles.body),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.of(context).pushNamed('/login'),
                    child: Text(
                      l10n.tr('Log In', 'تسجيل الدخول'),
                      style: l10n.style(AppTextStyles.link),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot();
  @override
  Widget build(BuildContext context) =>
      Container(width: 6, height: 6, decoration: const BoxDecoration(color: AppColors.camel, shape: BoxShape.circle));
}
