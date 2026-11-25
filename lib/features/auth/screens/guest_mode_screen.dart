import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/styliq_widgets.dart';
import '../cubit/auth_cubit.dart';

/// Guest Mode (Figma: Guest Mode Screen, node 30-714).
class GuestModeScreen extends StatelessWidget {
  const GuestModeScreen({super.key});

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
            const Center(child: MonogramEmblem(diameter: 64, withSparkle: true)),
            const SizedBox(height: 14),
            const Center(
              child: Text('STYLIQ ATELIER PREVIEW',
                  style: TextStyle(fontFamily: AppTextStyles.sans, fontSize: 11, letterSpacing: 3, color: AppColors.bronze, fontWeight: FontWeight.w600)),
            ),
            const SizedBox(height: 10),
            const Text('Explore as Guest', textAlign: TextAlign.center, style: AppTextStyles.displayMedium),
            const SizedBox(height: 10),
            const Text(
              'Experience the StyliQ atelier before creating an account. Browse curated looks, try demo outfit formulas, and test our AI color matching.',
              textAlign: TextAlign.center, style: AppTextStyles.body,
            ),
            const SizedBox(height: 22),
            const _GuestCard(icon: Icons.menu_book_outlined, title: 'Browse Curated Capsules', tag: 'Archive', body: 'Full public archive with season runway edits, micro-trends, and timeless foundations.'),
            const SizedBox(height: 12),
            const _GuestCard(icon: Icons.auto_awesome, title: 'Try AI Styling Demo', tag: 'Demo', body: 'Preview static sample garment combinations. Real AI styling arrives with the team backend.'),
            const SizedBox(height: 12),
            const _GuestCard(icon: Icons.checkroom, title: 'Preview Wardrobe Organizer', tag: 'Demo', body: 'Explore virtual closet racks, fabric analytics, and dynamic category tags.'),
            const SizedBox(height: 22),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('FEATURED LOOK PREVIEWS', style: AppTextStyles.caps),
                Text('Updated daily', style: TextStyle(fontFamily: AppTextStyles.sans, fontSize: 12, color: AppColors.grayText)),
              ],
            ),
            const SizedBox(height: 12),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ArchImage(asset: 'assets/images/guest_beige.jpg', width: 96, height: 128, label: 'Marigold Tracksuit'),
                SizedBox(width: 10),
                ArchImage(asset: 'assets/images/guest_drapes.jpg', width: 96, height: 128, label: 'Pink Wool Coat'),
                SizedBox(width: 10),
                ArchImage(asset: 'assets/images/guest_noir.jpg', width: 96, height: 128, label: 'Red Tee & Black Jacket'),
              ],
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: AppColors.cream, borderRadius: BorderRadius.circular(18)),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline, size: 18, color: AppColors.bronze),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text('Note: Synchronizing personal garments and saving custom lookbooks requires an account.', style: AppTextStyles.body),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            BlocConsumer<AuthCubit, AuthState>(
              listener: (context, state) {
                if (state.status == AuthStatus.guest) {
                  Navigator.of(context).pushNamedAndRemoveUntil('/home', (r) => false);
                }
              },
              builder: (context, state) => PillButton(
                label: 'Continue as Guest',
                showArrow: true,
                onPressed: () => context.read<AuthCubit>().continueAsGuest(),
              ),
            ),
            const SizedBox(height: 12),
            PillButton(
              label: 'Create an Account',
              variant: PillVariant.cream,
              leading: const Icon(Icons.person_add_alt, size: 18, color: AppColors.ink),
              onPressed: () => Navigator.of(context).pushNamed('/create-account'),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Log In to Sync Data ', style: AppTextStyles.body),
                GestureDetector(
                  onTap: () => Navigator.of(context).pushNamed('/login'),
                  child: const Icon(Icons.lock_outline, size: 14, color: AppColors.grayText),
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

class _GuestCard extends StatelessWidget {
  const _GuestCard({required this.icon, required this.title, required this.tag, required this.body});
  final IconData icon;
  final String title, tag, body;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(22), border: Border.all(color: AppColors.border)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(radius: 22, backgroundColor: AppColors.camelLight, child: Icon(icon, size: 20, color: AppColors.bronze)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(child: Text(title, style: AppTextStyles.bodyStrong.copyWith(fontSize: 15))),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(color: AppColors.camelLight, borderRadius: BorderRadius.circular(10)),
                      child: Text(tag, style: AppTextStyles.caps.copyWith(fontSize: 9)),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(body, style: AppTextStyles.body),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
