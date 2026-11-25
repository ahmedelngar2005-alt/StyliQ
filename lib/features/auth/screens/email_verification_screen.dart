import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/data/mock_profile.dart';
import '../../../core/locale/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/styliq_widgets.dart';
import '../cubit/auth_cubit.dart';

/// Email Verification (Figma: Email Verification Screen, node 30-610).
class EmailVerificationScreen extends StatefulWidget {
  const EmailVerificationScreen({super.key});

  @override
  State<EmailVerificationScreen> createState() => _EmailVerificationScreenState();
}

class _EmailVerificationScreenState extends State<EmailVerificationScreen> {
  final _digits = List.generate(6, (_) => TextEditingController());
  final _focus = List.generate(6, (_) => FocusNode());
  int _resendSeconds = 48;
  bool _canResend = false;

  String get _code => _digits.map((d) => d.text).join();

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  void _startCountdown() {
    Future.doWhile(() async {
      await Future<void>.delayed(const Duration(seconds: 1));
      if (!mounted) return false;
      setState(() {
        if (_resendSeconds > 0) {
          _resendSeconds--;
        } else {
          _canResend = true;
        }
      });
      return _resendSeconds > 0;
    });
  }

  void _resend(AppL10n l10n) {
    if (!_canResend) return;
    setState(() { _resendSeconds = 48; _canResend = false; });
    _startCountdown();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.tr('Verification code re-sent (mock).', 'تمت إعادة إرسال رمز التحقق (تجريبي).'))),
    );
  }

  @override
  void dispose() {
    for (final d in _digits) { d.dispose(); }
    for (final f in _focus) { f.dispose(); }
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
            const Center(child: _MailEmblem()),
            const SizedBox(height: 24),
            Text(
              l10n.tr('Verify Your Email', 'تحقّق من بريدك الإلكتروني'),
              textAlign: TextAlign.center,
              style: l10n.style(AppTextStyles.displayMedium),
            ),
            const SizedBox(height: 10),
            Text(
              l10n.tr(
                'We have sent a 6-digit verification code to your email address:',
                'أرسلنا رمز تحقق مكوناً من ٦ أرقام إلى بريدك الإلكتروني:',
              ),
              textAlign: TextAlign.center,
              style: l10n.style(AppTextStyles.body),
            ),
            const SizedBox(height: 14),
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(color: AppColors.cream, borderRadius: BorderRadius.circular(24)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(child: Text(MockProfile.email, style: AppTextStyles.bodyStrong, overflow: TextOverflow.ellipsis)),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: Text(l10n.tr('CHANGE EMAIL', 'تغيير البريد'), style: l10n.caps.copyWith(fontSize: 10)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
            Directionality(
              textDirection: TextDirection.ltr,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(6, (i) {
                  return Container(
                    width: 48, height: 58,
                    margin: EdgeInsets.only(right: i < 5 ? 8 : 0),
                    decoration: BoxDecoration(
                      color: _digits[i].text.isNotEmpty ? AppColors.cream : AppColors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: TextField(
                      controller: _digits[i],
                      focusNode: _focus[i],
                      textAlign: TextAlign.center,
                      maxLength: 1,
                      keyboardType: TextInputType.number,
                      style: AppTextStyles.headlineSerif,
                      decoration: const InputDecoration(counterText: '', border: InputBorder.none),
                      onChanged: (v) {
                        setState(() {});
                        if (v.isNotEmpty && i < 5) _focus[i + 1].requestFocus();
                        if (v.isEmpty && i > 0) _focus[i - 1].requestFocus();
                      },
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.verified_user_outlined, size: 14, color: AppColors.bronze),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    l10n.tr('Encrypted verification token sent via Atelier Vault', 'تم إرسال رمز تحقق مشفر عبر خزنة الأتيليه'),
                    style: l10n.style(AppTextStyles.body),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.schedule, size: 14, color: AppColors.grayText),
                const SizedBox(width: 6),
                Text(l10n.tr('Resend code in ', 'إعادة الإرسال خلال '), style: l10n.style(AppTextStyles.body)),
                Text(
                  _canResend
                      ? l10n.tr('Ready', 'جاهز')
                      : '00:${_resendSeconds.toString().padLeft(2, '0')}',
                  style: l10n.style(AppTextStyles.label.copyWith(color: AppColors.bronze)),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Center(
              child: GestureDetector(
                onTap: _canResend ? () => _resend(l10n) : null,
                child: Text(
                  l10n.tr('Resend Code', 'إعادة إرسال الرمز'),
                  style: l10n.style(AppTextStyles.link.copyWith(
                    color: _canResend ? AppColors.bronze : AppColors.hint,
                    decoration: TextDecoration.none,
                  )),
                ),
              ),
            ),
            const SizedBox(height: 22),
            BlocConsumer<AuthCubit, AuthState>(
              listener: (context, state) {
                if (state.status == AuthStatus.authenticated) {
                  Navigator.of(context).pushNamedAndRemoveUntil('/home', (r) => false);
                }
              },
              builder: (context, state) => PillButton(
                label: state.status == AuthStatus.submitting
                    ? l10n.tr('Verifying…', 'جارٍ التحقق…')
                    : l10n.tr('Verify & Continue', 'تحقّق وتابع'),
                showArrow: true,
                onPressed: state.status != AuthStatus.submitting
                    ? () => context.read<AuthCubit>().verifyEmailCode(_code)
                    : null,
              ),
            ),
            const SizedBox(height: 22),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(l10n.tr('Need assistance? ', 'هل تحتاج مساعدة؟ '), style: l10n.style(AppTextStyles.body)),
                Text(l10n.tr('Contact StyliQ Concierge', 'تواصل مع كونسيرج StyliQ'), style: l10n.style(AppTextStyles.label.copyWith(color: AppColors.bronze))),
                const SizedBox(width: 4),
                const Icon(Icons.headset_mic_outlined, size: 14, color: AppColors.bronze),
              ],
            ),
            const SizedBox(height: 18),
            Center(
              child: Text(
                l10n.tr('HAUTE COUTURE AI  •  MAISON DE STYLISME', 'أزياء ذكية رفيعة • دار تنسيق StyliQ'),
                style: l10n.style(const TextStyle(fontFamily: AppTextStyles.sans, fontSize: 10, letterSpacing: 2, color: AppColors.camel)),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _MailEmblem extends StatelessWidget {
  const _MailEmblem();

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 88, height: 88,
          decoration: const BoxDecoration(color: AppColors.cream, shape: BoxShape.circle),
          child: const Center(child: Icon(Icons.mail_outline, size: 36, color: AppColors.bronze)),
        ),
        const Positioned(
          top: -4, right: -4,
          child: CircleAvatar(radius: 13, backgroundColor: AppColors.camelLight, child: Icon(Icons.auto_awesome, size: 13, color: AppColors.bronze)),
        ),
        const Positioned(
          bottom: 2, left: -8,
          child: CircleAvatar(radius: 11, backgroundColor: AppColors.white, child: Icon(Icons.chevron_left, size: 14, color: AppColors.ink)),
        ),
      ],
    );
  }
}
