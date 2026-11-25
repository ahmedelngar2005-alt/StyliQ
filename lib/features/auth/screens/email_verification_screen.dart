import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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

  String get _code => _digits.map((d) => d.text).join();

  @override
  void dispose() {
    for (final d in _digits) { d.dispose(); }
    for (final f in _focus) { f.dispose(); }
    super.dispose();
  }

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
            const Center(child: _MailEmblem()),
            const SizedBox(height: 24),
            const Text('Verify Your Email', textAlign: TextAlign.center, style: AppTextStyles.displayMedium),
            const SizedBox(height: 10),
            const Text('We have sent a 6-digit verification code to your email address:',
                textAlign: TextAlign.center, style: AppTextStyles.body),
            const SizedBox(height: 14),
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(color: AppColors.cream, borderRadius: BorderRadius.circular(24)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('alexandra.vogue@atelier.com', style: AppTextStyles.bodyStrong),
                    const SizedBox(width: 10),
                    Text('CHANGE EMAIL', style: AppTextStyles.caps.copyWith(fontSize: 10)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(6, (i) {
                return Container(
                  width: 48, height: 58,
                  margin: EdgeInsetsDirectional.only(end: i < 5 ? 8 : 0),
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
            const SizedBox(height: 16),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.verified_user_outlined, size: 14, color: AppColors.bronze),
                SizedBox(width: 6),
                Flexible(child: Text('Encrypted verification token sent via Atelier Vault', style: AppTextStyles.body)),
              ],
            ),
            const SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.schedule, size: 14, color: AppColors.grayText),
                const SizedBox(width: 6),
                const Text('Resend code in ', style: AppTextStyles.body),
                Text('00:48', style: AppTextStyles.label.copyWith(color: AppColors.bronze)),
              ],
            ),
            const SizedBox(height: 6),
            Center(child: Text('Resend Code', style: AppTextStyles.link.copyWith(color: AppColors.camel))),
            const SizedBox(height: 22),
            BlocConsumer<AuthCubit, AuthState>(
              listener: (context, state) {
                if (state.status == AuthStatus.authenticated) {
                  Navigator.of(context).pushNamedAndRemoveUntil('/home', (r) => false);
                }
              },
              builder: (context, state) => PillButton(
                label: 'Verify & Continue',
                showArrow: true,
                onPressed: () => context.read<AuthCubit>().verifyEmailCode(_code),
              ),
            ),
            const SizedBox(height: 22),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Need assistance? ', style: AppTextStyles.body),
                Text('Contact StyliQ Concierge', style: AppTextStyles.label.copyWith(color: AppColors.bronze)),
                const Icon(Icons.headset_mic_outlined, size: 14, color: AppColors.bronze),
              ],
            ),
            const SizedBox(height: 18),
            const Center(
              child: Text('HAUTE COUTURE AI  •  MAISON DE STYLISME',
                  style: TextStyle(fontFamily: AppTextStyles.sans, fontSize: 10, letterSpacing: 2, color: AppColors.camel)),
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
