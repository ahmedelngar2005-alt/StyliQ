import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/styliq_widgets.dart';
import '../cubit/auth_cubit.dart';

/// Forgot / Reset Password (Figma: Forgot Password Screen, node 30-520).
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _email = TextEditingController();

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
            Center(
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 84, height: 84,
                    decoration: const BoxDecoration(color: AppColors.cream, shape: BoxShape.circle),
                    child: const Center(child: Icon(Icons.lock_person_outlined, size: 34, color: AppColors.bronze)),
                  ),
                  const Positioned(
                    top: -2, right: -2,
                    child: CircleAvatar(radius: 13, backgroundColor: AppColors.ink, child: Icon(Icons.add, size: 14, color: AppColors.white)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.lock_outline, size: 12, color: AppColors.bronze),
                  SizedBox(width: 6),
                  Text('STYLIQ VAULT ACCESS', style: AppTextStyles.caps),
                ],
              ),
            ),
            const SizedBox(height: 10),
            const Text('Reset Password', textAlign: TextAlign.center, style: AppTextStyles.displayMedium),
            const SizedBox(height: 10),
            const Text('Enter your registered email address and we\'ll send you a secure link and code to recover your account.',
                textAlign: TextAlign.center, style: AppTextStyles.body),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: AppColors.border)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AtelierField(label: 'Email Address', hint: 'curator@styli-q.com', icon: Icons.mail_outline, controller: _email, keyboardType: TextInputType.emailAddress),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: AppColors.cream, borderRadius: BorderRadius.circular(16)),
                    child: const Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.verified_user_outlined, size: 16, color: AppColors.bronze),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text('Encrypted authentication link expires in 15 minutes. High-fashion wardrobe privacy guaranteed.',
                              style: AppTextStyles.body),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            BlocBuilder<AuthCubit, AuthState>(
              builder: (context, state) => PillButton(
                label: state.status == AuthStatus.submitting ? 'Sending…' : 'Send Reset Link',
                showArrow: true,
                onPressed: () {
                  context.read<AuthCubit>().sendPasswordReset(_email.text);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Reset link sent (mock). Check your inbox.')),
                  );
                },
              ),
            ),
            const SizedBox(height: 22),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: AppColors.cream, borderRadius: BorderRadius.circular(20)),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.asset('assets/images/auth_fit.jpg', width: 64, height: 64, fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(width: 64, height: 64, color: AppColors.camel)),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('CONCIERGE PROTECTION', style: AppTextStyles.caps),
                        SizedBox(height: 4),
                        Text('Preserving Your Curation', style: AppTextStyles.headlineSerif),
                        SizedBox(height: 4),
                        Text('Personalized AI measurements and virtual archiving stay sealed.', style: AppTextStyles.body),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Remember your password? ', style: AppTextStyles.body),
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: const Text('Back to Login', style: AppTextStyles.link),
                ),
              ],
            ),
            const SizedBox(height: 14),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.headset_mic_outlined, size: 14, color: AppColors.bronze),
                SizedBox(width: 6),
                Text('Need personal assistance? Contact StyliQ Concierge', style: AppTextStyles.body),
              ],
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
