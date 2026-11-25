import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/styliq_widgets.dart';

/// Welcome Screen (Figma: Welcome Screen, node 30-219).
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                      Positioned(
                        top: 14, left: 14,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                          decoration: BoxDecoration(
                            color: AppColors.ivory.withValues(alpha: 0.9),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.auto_awesome, size: 13, color: AppColors.bronze),
                              SizedBox(width: 6),
                              Text('AI HAUTE ATELIER', style: AppTextStyles.caps),
                            ],
                          ),
                        ),
                      ),
                      const Positioned(
                        left: 18, bottom: 16, right: 18,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('LOOK EDITION 01',
                                style: TextStyle(fontFamily: AppTextStyles.sans, fontSize: 10, letterSpacing: 2, color: AppColors.camelLight)),
                            SizedBox(height: 4),
                            Text('Neutral Fluid Tailoring',
                                style: TextStyle(fontFamily: AppTextStyles.serif, fontSize: 22, fontWeight: FontWeight.w600, color: AppColors.white)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 22),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(width: 16, child: Divider(thickness: 1, color: AppColors.camel)),
                  Flexible(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Text('HAUTE PRECISION', style: AppTextStyles.caps, overflow: TextOverflow.ellipsis),
                    ),
                  ),
                  SizedBox(width: 16, child: Divider(thickness: 1, color: AppColors.camel)),
                ],
              ),
              const SizedBox(height: 14),
              const Text('Discover Your Personal Style',
                  textAlign: TextAlign.center, style: AppTextStyles.displayMedium),
              const SizedBox(height: 10),
              const Text(
                'Curated AI styling, smart wardrobe organization, and personalized daily looks tailored just for you.',
                textAlign: TextAlign.center, style: AppTextStyles.body,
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
                label: 'Get Started',
                showArrow: true,
                onPressed: () => Navigator.of(context).pushNamed('/onboarding'),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Already have an account? ', style: AppTextStyles.body),
                  GestureDetector(
                    onTap: () => Navigator.of(context).pushNamed('/login'),
                    child: const Text('Log In', style: AppTextStyles.link),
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
