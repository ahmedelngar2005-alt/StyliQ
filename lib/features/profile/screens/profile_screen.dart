import 'package:flutter/material.dart';

import '../../../core/data/mock_profile.dart';
import 'edit_profile_screen.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/styliq_widgets.dart';
import '../../home/screens/home_screen.dart' show StyliQBottomNav, StyliQTab;

/// Profile — Figma node 2-6240.
/// Static mock profile; no live services.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Future<void> _openEdit() async {
    await Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const EditProfileScreen()));
    setState(() {}); // reflect saved mock edits
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ivory,
      bottomNavigationBar: const StyliQBottomNav(active: StyliQTab.profile),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          children: [
            const SizedBox(height: 8),
            Row(
              children: [
                const StyliQLogo(size: 20, showWordmark: false),
                const SizedBox(width: 8),
                Text('• Profile',
                    style: AppTextStyles.headlineSerif.copyWith(fontSize: 20)),
                const Spacer(),
                const LanguageToggle(),
                const SizedBox(width: 8),
                const CircleAvatar(
                  radius: 16,
                  backgroundImage: AssetImage('assets/images/avatar.jpg'),
                ),
              ],
            ),
            const SizedBox(height: 14),
            // Identity card
            Container(
              padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                children: [
                  Stack(
                    children: [
                      const CircleAvatar(
                        radius: 42,
                        backgroundImage: AssetImage('assets/images/avatar.jpg'),
                      ),
                      Positioned(
                        right: 0,
                        bottom: 2,
                        child: Container(
                          width: 24, height: 24,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.ink,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: const Icon(Icons.photo_camera, size: 11, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(MockProfile.name,
                          style: AppTextStyles.headlineSerif.copyWith(fontSize: 21)),
                      const SizedBox(width: 5),
                      const Icon(Icons.verified, size: 16, color: AppColors.bronze),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text('alexandra.vogue@atelier.com',
                      style: AppTextStyles.body.copyWith(fontSize: 12, color: AppColors.hint)),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.camelLight,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.diamond_outlined, size: 13, color: AppColors.bronze),
                        const SizedBox(width: 5),
                        Text('ATELIER SALON MEMBER',
                            style: AppTextStyles.caps.copyWith(fontSize: 9.5, color: AppColors.bronze)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 44,
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.ink,
                        padding: const EdgeInsets.symmetric(horizontal: 22),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
                      ),
                      onPressed: _openEdit,
                      icon: const Icon(Icons.edit_outlined, size: 15, color: Colors.white),
                      label: Text('Edit Profile',
                          style: AppTextStyles.button.copyWith(color: Colors.white, fontSize: 13)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Stats
            const Row(
              children: [
                Expanded(child: _StatCard(value: '142', label: 'Wardrobe Pieces', sub: '+8 this season')),
                SizedBox(width: 10),
                Expanded(child: _StatCard(value: '38', label: 'Saved Outfits', sub: '4 capsules')),
                SizedBox(width: 10),
                Expanded(child: _StatCard(value: '96%', label: 'Wear Ratio', sub: 'Optimal rotation')),
              ],
            ),
            const SizedBox(height: 14),
            // Style DNA
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.psychology_outlined, size: 18, color: AppColors.bronze),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text('Style DNA & Signature',
                            style: AppTextStyles.headlineSerif.copyWith(fontSize: 18)),
                      ),
                      Text('My Profile →',
                          style: AppTextStyles.label.copyWith(fontSize: 11.5, color: AppColors.bronze)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text('PREFERRED AESTHETICS', style: AppTextStyles.caps.copyWith(fontSize: 9.5)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: const [
                      _DnaChip('Minimal Classic'),
                      _DnaChip('Parisian Chic'),
                      _DnaChip('Warm Tailoring'),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text('SIGNATURE PALETTE', style: AppTextStyles.caps.copyWith(fontSize: 9.5)),
                  const SizedBox(height: 8),
                  const Row(
                    children: [
                      Expanded(child: _PaletteTile(name: 'Warm Camel', color: Color(0xFFC9A876))),
                      SizedBox(width: 8),
                      Expanded(child: _PaletteTile(name: 'Charcoal', color: Color(0xFF3A3A3A))),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Row(
                    children: [
                      Expanded(child: _PaletteTile(name: 'Ivory Silk', color: Color(0xFFF3EDE2))),
                      SizedBox(width: 8),
                      Expanded(child: _PaletteTile(name: 'Olive Noir', color: Color(0xFF4A4A38))),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Row(
                    children: [
                      Expanded(
                        child: _PaletteTile(name: 'Body Fit & Silhouette', icon: Icons.checkroom),
                      ),
                      SizedBox(width: 8),
                      Expanded(child: _PaletteTile(name: 'Fluid Relaxed Tailoring')),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Text('ATELIER PREFERENCES', style: AppTextStyles.caps.copyWith(fontSize: 9.5)),
                const Spacer(),
                Text('v2.4 Editorial',
                    style: AppTextStyles.label.copyWith(fontSize: 10.5, color: AppColors.hint)),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: AppColors.border),
              ),
              child: const Column(
                children: [
                  _PrefRow(icon: Icons.person_outline, title: 'Account Settings', subtitle: 'Email, Security, Password'),
                  _PrefRow(icon: Icons.dry_cleaning, title: 'My Style Profile', subtitle: 'Manage Aesthetic & Color Filters'),
                  _PrefRow(icon: Icons.contrast, title: 'Appearance & Theme', subtitle: 'Light Mode / Studio Contrast', trailingChip: 'Editorial Light'),
                  _PrefRow(icon: Icons.translate, title: 'Language & Region', subtitle: 'English / العربية, Metric sizing', trailingChip: 'EN (UK)'),
                  _PrefRow(icon: Icons.notifications_outlined, title: 'Notifications & Alerts', subtitle: 'Daily 7:00 AM Outfit Briefs'),
                  _PrefRow(icon: Icons.lock_outline, title: 'Wardrobe Privacy & Vault', subtitle: 'Biometric FaceID lock enabled', trailingIcon: Icons.fingerprint),
                  _PrefRow(icon: Icons.support_agent, title: 'Help & Atelier Concierge', subtitle: '24/7 Personal Stylist Support', showDivider: false),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.value, required this.label, required this.sub});
  final String value;
  final String label;
  final String sub;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Text(value, style: AppTextStyles.headlineSerif.copyWith(fontSize: 24)),
          const SizedBox(height: 2),
          Text(label,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyStrong.copyWith(fontSize: 10.5)),
          Text(sub,
              textAlign: TextAlign.center,
              style: AppTextStyles.body.copyWith(fontSize: 9.5, color: AppColors.hint)),
        ],
      ),
    );
  }
}

class _DnaChip extends StatelessWidget {
  const _DnaChip(this.label);
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(label, style: AppTextStyles.label.copyWith(fontSize: 11.5)),
    );
  }
}

class _PaletteTile extends StatelessWidget {
  const _PaletteTile({required this.name, this.color, this.icon});
  final String name;
  final Color? color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          if (color != null) ...[
            Container(
              width: 18, height: 18,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color,
                border: Border.all(color: AppColors.border),
              ),
            ),
            const SizedBox(width: 8),
          ],
          if (icon != null) ...[
            Icon(icon, size: 14, color: AppColors.bronze),
            const SizedBox(width: 8),
          ],
          Expanded(
            child: Text(name,
                style: AppTextStyles.label.copyWith(fontSize: 11),
                overflow: TextOverflow.ellipsis),
          ),
        ],
      ),
    );
  }
}

class _PrefRow extends StatelessWidget {
  const _PrefRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.trailingChip,
    this.trailingIcon,
    this.showDivider = true,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String? trailingChip;
  final IconData? trailingIcon;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              CircleAvatar(
                radius: 17,
                backgroundColor: AppColors.cream,
                child: Icon(icon, size: 16, color: AppColors.ink),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppTextStyles.bodyStrong.copyWith(fontSize: 14)),
                    Text(subtitle,
                        style: AppTextStyles.body.copyWith(fontSize: 11, color: AppColors.hint),
                        overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
              if (trailingChip != null) ...[
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.camelLight,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(trailingChip!,
                      style: AppTextStyles.label.copyWith(fontSize: 9.5, color: AppColors.bronze)),
                ),
                const SizedBox(width: 6),
              ],
              if (trailingIcon != null) ...[
                Icon(trailingIcon, size: 16, color: AppColors.bronze),
                const SizedBox(width: 6),
              ],
              const Icon(Icons.chevron_right, size: 18, color: AppColors.hint),
            ],
          ),
        ),
        if (showDivider)
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 14),
            child: Divider(height: 1, color: AppColors.border),
          ),
      ],
    );
  }
}
