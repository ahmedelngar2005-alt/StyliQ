import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/styliq_widgets.dart';

/// Authentication Welcome (Figma: Authentication Welcome, node 30-923).
class AuthWelcomeScreen extends StatelessWidget {
  const AuthWelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          children: [
            const SizedBox(height: 8),
            const StyliQTopBar(),
            const SizedBox(height: 28),
            const Center(child: MonogramEmblem(diameter: 76, withSparkle: true)),
            const SizedBox(height: 26),
            const Text('Elevate Your Everyday\nWardrobe',
                textAlign: TextAlign.center, style: AppTextStyles.displayMedium),
            const SizedBox(height: 12),
            const Text('Join the private atelier of AI-curated\npersonal styling.',
                textAlign: TextAlign.center, style: AppTextStyles.body),
            const SizedBox(height: 16),
            const Center(child: ChipPill(label: 'BESPOKE CAPSULES • EDITION 2025')),
            const SizedBox(height: 22),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.cream, borderRadius: BorderRadius.circular(28)),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ArchImage(asset: 'assets/images/auth_tailored.jpg', width: 88, height: 116, label: 'TAILORED'),
                  SizedBox(width: 12),
                  ArchImage(asset: 'assets/images/auth_curation.jpg', width: 88, height: 116, label: 'CURATION'),
                  SizedBox(width: 12),
                  ArchImage(asset: 'assets/images/auth_fit.jpg', width: 88, height: 116, label: 'FIT'),
                ],
              ),
            ),
            const SizedBox(height: 24),
            PillButton(
              label: 'Continue with Google',
              variant: PillVariant.white,
              leading: const Icon(Icons.g_mobiledata, size: 26, color: AppColors.ink),
              onPressed: () {},
            ),
            const SizedBox(height: 12),
            PillButton(
              label: 'Continue with Email',
              leading: const Icon(Icons.mail_outline, size: 18, color: AppColors.white),
              onPressed: () => Navigator.of(context).pushNamed('/create-account'),
            ),
            const SizedBox(height: 12),
            PillButton(
              label: 'Continue as Guest',
              variant: PillVariant.camel,
              leading: const Icon(Icons.person_outline, size: 18, color: AppColors.ink),
              onPressed: () => Navigator.of(context).pushNamed('/guest'),
            ),
            const SizedBox(height: 22),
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
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('New to StyliQ? ', style: AppTextStyles.body),
                GestureDetector(
                  onTap: () => Navigator.of(context).pushNamed('/create-account'),
                  child: const Text('Create Account', style: AppTextStyles.link),
                ),
              ],
            ),
            const SizedBox(height: 22),
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: AppTextStyles.body.copyWith(fontSize: 12),
                children: const [
                  TextSpan(text: 'By continuing, you agree to our '),
                  TextSpan(text: 'Terms of Service', style: TextStyle(fontWeight: FontWeight.w700, decoration: TextDecoration.underline, color: AppColors.ink)),
                  TextSpan(text: ' and\n'),
                  TextSpan(text: 'Privacy Policy', style: TextStyle(fontWeight: FontWeight.w700, decoration: TextDecoration.underline, color: AppColors.ink)),
                  TextSpan(text: '.'),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
