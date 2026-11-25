import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/styliq_widgets.dart';
import '../cubit/auth_cubit.dart';

/// Login (Figma: Login Screen, node 30-829).
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _remember = true;
  bool _hide = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          children: [
            const SizedBox(height: 8),
            const StyliQTopBar(),
            const SizedBox(height: 24),
            const Align(alignment: AlignmentDirectional.centerStart, child: ChipPill(label: 'AI HAUTE ATELIER')),
            const SizedBox(height: 14),
            const Text('Welcome Back', style: AppTextStyles.displayMedium),
            const SizedBox(height: 8),
            const Text('Sign in to access your digital wardrobe and personalized styling capsules.', style: AppTextStyles.body),
            const SizedBox(height: 24),
            AtelierField(label: 'Email Address', hint: 'alexandra@domain.com', icon: Icons.alternate_email, controller: _email, keyboardType: TextInputType.emailAddress),
            const SizedBox(height: 16),
            AtelierField(
              label: 'Password', hint: '••••••••••••', icon: Icons.lock_outline, controller: _password,
              obscure: _hide,
              trailing: IconButton(
                icon: Icon(_hide ? Icons.visibility_off_outlined : Icons.visibility_outlined, size: 19, color: AppColors.grayText),
                onPressed: () => setState(() => _hide = !_hide),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                SizedBox(
                  width: 24, height: 24,
                  child: Checkbox(
                    value: _remember,
                    onChanged: (v) => setState(() => _remember = v ?? false),
                    activeColor: AppColors.ink,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                  ),
                ),
                const SizedBox(width: 8),
                const Text('Remember me', style: AppTextStyles.bodyStrong),
                const Spacer(),
                GestureDetector(
                  onTap: () => Navigator.of(context).pushNamed('/forgot-password'),
                  child: Text('Forgot Password?', style: AppTextStyles.label.copyWith(color: AppColors.bronze)),
                ),
              ],
            ),
            const SizedBox(height: 22),
            BlocConsumer<AuthCubit, AuthState>(
              listener: (context, state) {
                if (state.status == AuthStatus.authenticated) {
                  Navigator.of(context).pushNamedAndRemoveUntil('/home', (r) => false);
                }
              },
              builder: (context, state) => PillButton(
                label: state.status == AuthStatus.submitting ? 'Signing In…' : 'Log In',
                showArrow: true,
                onPressed: state.status != AuthStatus.submitting
                    ? () => context.read<AuthCubit>().signIn(_email.text, _password.text)
                    : null,
              ),
            ),
            const SizedBox(height: 20),
            const Row(
              children: [
                Expanded(child: Divider(color: AppColors.border)),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  child: Text('OR CONTINUE WITH', style: AppTextStyles.caps),
                ),
                Expanded(child: Divider(color: AppColors.border)),
              ],
            ),
            const SizedBox(height: 20),
            PillButton(
              label: 'Continue with Google',
              variant: PillVariant.white,
              leading: const Icon(Icons.g_mobiledata, size: 26, color: AppColors.ink),
              onPressed: () {},
            ),
            const SizedBox(height: 22),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: AppColors.cream, borderRadius: BorderRadius.circular(20)),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.asset('assets/images/auth_curation.jpg', width: 52, height: 52, fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(width: 52, height: 52, color: AppColors.camel)),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          Icon(Icons.checkroom, size: 12, color: AppColors.bronze),
                          SizedBox(width: 5),
                          Text('AUTUMN CAPSULE #04', style: AppTextStyles.caps),
                        ]),
                        SizedBox(height: 4),
                        Text('Curated 12 pieces waiting in your salon', style: AppTextStyles.body),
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
                const Text('Don\'t have an account? ', style: AppTextStyles.body),
                GestureDetector(
                  onTap: () => Navigator.of(context).pushNamed('/create-account'),
                  child: const Text('Create Account', style: AppTextStyles.link),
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
