import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/styliq_widgets.dart';
import '../cubit/auth_cubit.dart';

/// Create Account (Figma: Create Account Screen, node 30-393).
class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  bool _agree = false;
  bool _hidePassword = true;

  int get _strength {
    final p = _password.text;
    if (p.isEmpty) return 0;
    var s = 1;
    if (p.length >= 8) s++;
    if (RegExp(r'[0-9]').hasMatch(p) && RegExp(r'[a-zA-Z]').hasMatch(p)) s++;
    if (RegExp(r'[^a-zA-Z0-9]').hasMatch(p)) s++;
    if (p.length >= 14) s++;
    return s;
  }

  @override
  Widget build(BuildContext context) {
    final strength = _strength;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          children: [
            const SizedBox(height: 8),
            const StyliQTopBar(),
            const SizedBox(height: 20),
            const Align(alignment: AlignmentDirectional.centerStart, child: ChipPill(label: 'ATELIER ACCESS')),
            const SizedBox(height: 14),
            const Text('Create Your Atelier Profile', style: AppTextStyles.displayMedium),
            const SizedBox(height: 8),
            const Text('Begin curating your smart wardrobe and bespoke outfit looks.', style: AppTextStyles.body),
            const SizedBox(height: 24),
            AtelierField(label: 'Full Name', hint: 'e.g. Elena Rostova', icon: Icons.person_outline, controller: _name),
            const SizedBox(height: 16),
            AtelierField(label: 'Email Address', hint: 'e.g. elena@example.com', icon: Icons.alternate_email, controller: _email, keyboardType: TextInputType.emailAddress),
            const SizedBox(height: 16),
            AtelierField(
              label: 'Password', hint: 'FashionCurator2025!', icon: Icons.lock_outline, controller: _password,
              obscure: _hidePassword,
              trailing: IconButton(
                icon: Icon(_hidePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined, size: 19, color: AppColors.grayText),
                onPressed: () => setState(() => _hidePassword = !_hidePassword),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                ...List.generate(5, (i) => Expanded(
                      child: Container(
                        height: 5,
                        margin: EdgeInsetsDirectional.only(end: i < 4 ? 5 : 0),
                        decoration: BoxDecoration(
                          color: i < strength ? AppColors.bronze : AppColors.border,
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    )),
                const SizedBox(width: 10),
                Text(strength >= 4 ? 'STRONG' : (strength >= 2 ? 'FAIR' : 'WEAK'),
                    style: AppTextStyles.caps.copyWith(color: AppColors.grayText, fontSize: 10)),
              ],
            ),
            const SizedBox(height: 16),
            AtelierField(
              label: 'Confirm Password', hint: 'FashionCurator2025!', icon: Icons.verified_user_outlined, controller: _confirm,
              obscure: _hidePassword,
              trailing: IconButton(
                icon: Icon(_hidePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined, size: 19, color: AppColors.grayText),
                onPressed: () => setState(() => _hidePassword = !_hidePassword),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 24, height: 24,
                  child: Checkbox(
                    value: _agree,
                    onChanged: (v) => setState(() => _agree = v ?? false),
                    activeColor: AppColors.ink,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    side: const BorderSide(color: AppColors.border),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      style: AppTextStyles.body,
                      children: const [
                        TextSpan(text: 'I agree to StyliQ '),
                        TextSpan(text: 'Terms of Service', style: TextStyle(fontWeight: FontWeight.w700, decoration: TextDecoration.underline, color: AppColors.ink)),
                        TextSpan(text: ' and '),
                        TextSpan(text: 'Privacy Policy', style: TextStyle(fontWeight: FontWeight.w700, decoration: TextDecoration.underline, color: AppColors.ink)),
                        TextSpan(text: ' .'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            BlocConsumer<AuthCubit, AuthState>(
              listener: (context, state) {
                if (state.status == AuthStatus.authenticated) {
                  Navigator.of(context).pushNamed('/verify-email');
                }
              },
              builder: (context, state) => PillButton(
                label: state.status == AuthStatus.submitting ? 'Creating…' : 'Create Account',
                showArrow: true,
                onPressed: _agree && state.status != AuthStatus.submitting
                    ? () => context.read<AuthCubit>().createAccount(_name.text, _email.text, _password.text)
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
            const SizedBox(height: 20),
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
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: AppColors.cream, borderRadius: BorderRadius.circular(20)),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.asset('assets/images/auth_tailored.jpg', width: 52, height: 52, fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(width: 52, height: 52, color: AppColors.camel)),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          Icon(Icons.auto_awesome, size: 12, color: AppColors.bronze),
                          SizedBox(width: 5),
                          Text('BESPOKE WARDROBE AI', style: AppTextStyles.caps),
                        ]),
                        SizedBox(height: 4),
                        Text('Hyper-personalized styling suited to your silhouette', style: AppTextStyles.body),
                      ],
                    ),
                  ),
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
