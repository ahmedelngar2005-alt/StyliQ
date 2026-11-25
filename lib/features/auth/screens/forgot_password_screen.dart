import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/locale/app_strings.dart';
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
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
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
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.lock_outline, size: 12, color: AppColors.bronze),
                  const SizedBox(width: 6),
                  Text(l10n.tr('STYLIQ VAULT ACCESS', 'دخول خزنة StyliQ'), style: l10n.caps),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Text(
              l10n.tr('Reset Password', 'إعادة تعيين كلمة المرور'),
              textAlign: TextAlign.center,
              style: l10n.style(AppTextStyles.displayMedium),
            ),
            const SizedBox(height: 10),
            Text(
              l10n.tr(
                'Enter your registered email address and we\'ll send you a secure link and code to recover your account.',
                'أدخل بريدك الإلكتروني المسجّل وسنرسل لك رابطاً ورمزاً آمناً لاستعادة حسابك.',
              ),
              textAlign: TextAlign.center,
              style: l10n.style(AppTextStyles.body),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: AppColors.border)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AtelierField(
                    label: l10n.tr('Email Address', 'البريد الإلكتروني'),
                    hint: 'curator@styli-q.com',
                    icon: Icons.mail_outline,
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: AppColors.cream, borderRadius: BorderRadius.circular(16)),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.verified_user_outlined, size: 16, color: AppColors.bronze),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            l10n.tr(
                              'Encrypted authentication link expires in 15 minutes. High-fashion wardrobe privacy guaranteed.',
                              'ينتهي رابط المصادقة المشفّر خلال ١٥ دقيقة. خصوصية خزانتك مضمونة بالكامل.',
                            ),
                            style: l10n.style(AppTextStyles.body),
                          ),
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
                label: state.status == AuthStatus.submitting
                    ? l10n.tr('Sending…', 'جارٍ الإرسال…')
                    : l10n.tr('Send Reset Link', 'إرسال رابط الاستعادة'),
                showArrow: true,
                onPressed: state.status != AuthStatus.submitting
                    ? () {
                        context.read<AuthCubit>().sendPasswordReset(_email.text);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(l10n.tr(
                              'Reset link sent (mock). Check your inbox.',
                              'تم إرسال رابط الاستعادة (تجريبي). تفقد بريدك.',
                            )),
                          ),
                        );
                      }
                    : null,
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
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.tr('CONCIERGE PROTECTION', 'حماية الكونسيرج'), style: l10n.caps),
                        const SizedBox(height: 4),
                        Text(l10n.tr('Preserving Your Curation', 'حفظ تنسيقاتك الخاصة'), style: l10n.style(AppTextStyles.headlineSerif)),
                        const SizedBox(height: 4),
                        Text(
                          l10n.tr(
                            'Personalized AI measurements and virtual archiving stay sealed.',
                            'تبقى مقاساتك الذكية وأرشيفك الرقمي محفوظين بأمان.',
                          ),
                          style: l10n.style(AppTextStyles.body),
                        ),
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
                Text(l10n.tr('Remember your password? ', 'تذكّرت كلمة المرور؟ '), style: l10n.style(AppTextStyles.body)),
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Text(l10n.tr('Back to Login', 'العودة لتسجيل الدخول'), style: l10n.style(AppTextStyles.link)),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.headset_mic_outlined, size: 14, color: AppColors.bronze),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    l10n.tr('Need personal assistance? Contact StyliQ Concierge', 'تحتاج مساعدة شخصية؟ تواصل مع كونسيرج StyliQ'),
                    style: l10n.style(AppTextStyles.body),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
