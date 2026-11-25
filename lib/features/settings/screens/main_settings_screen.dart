import 'package:flutter/material.dart';
import 'package:styliq/core/theme/app_colors.dart';
import 'package:styliq/core/theme/app_text_styles.dart';
import 'package:styliq/core/widgets/styliq_widgets.dart';
import 'package:styliq/features/home/screens/home_screen.dart';
import 'package:styliq/features/notifications/screens/notifications_screen.dart';
import 'package:styliq/features/profile/screens/edit_profile_screen.dart';
import 'package:styliq/features/profile/screens/language_selection_screen.dart';
import 'package:styliq/features/profile/screens/my_style_profile_screen.dart';
import 'package:styliq/features/settings/screens/theme_gallery_screen.dart';
import 'package:styliq/features/wardrobe/screens/camera_permission_screen.dart';
import 'package:styliq/features/wardrobe/screens/empty_favorites_screen.dart';
import 'package:styliq/features/wardrobe/screens/my_wardrobe_screen.dart';

class MainSettingsScreen extends StatelessWidget {
  const MainSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ivory,
      bottomNavigationBar: const StyliQBottomNav(active: StyliQTab.profile),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          children: [
            const Row(
              children: [
                BackCircle(),
                Expanded(child: Center(child: Text('Atelier Settings', style: AppTextStyles.bodyStrong))),
                LanguageToggle(compact: true),
                SizedBox(width: 8),
                CircleAvatar(radius: 16, backgroundImage: AssetImage('assets/images/avatar.jpg')),
              ],
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(children: [
                const CircleAvatar(radius: 28, backgroundImage: AssetImage('assets/images/avatar.jpg')),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const Row(children: [
                      Text('Alex Vance', style: AppTextStyles.bodyStrong),
                      SizedBox(width: 4),
                      Icon(Icons.verified, size: 15, color: AppColors.bronze),
                    ]),
                    const SizedBox(height: 2),
                    Text('alex.vance@atelier-couture.io', style: AppTextStyles.body.copyWith(fontSize: 11), overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                      decoration: BoxDecoration(color: AppColors.camelLight, borderRadius: BorderRadius.circular(12)),
                      child: Text('HAUTE VIP TIER', style: AppTextStyles.caps.copyWith(fontSize: 9)),
                    ),
                  ]),
                ),
                Column(children: [
                  Container(
                    width: 42, height: 42,
                    decoration: BoxDecoration(
                      color: AppColors.cream, borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: const Icon(Icons.qr_code_2, size: 22, color: AppColors.ink),
                  ),
                  const SizedBox(height: 4),
                  Text('Synchronized Vault', style: AppTextStyles.caps.copyWith(fontSize: 7)),
                ]),
              ]),
            ),
            const SizedBox(height: 20),
            const _Section('ACCOUNT', [
              (Icons.person_outline, 'Personal Information', 'Full name, email & verified status'),
              (Icons.edit_outlined, 'Edit Profile', 'Update portrait, handle & styling bio'),
              (Icons.lock_outline, 'Password & Security', 'Biometric FaceID, passcode & login activity'),
            ]),
            const _Section('APPEARANCE & PERSONALIZATION', [
              (Icons.palette_outlined, 'Themes', 'Minimal Beige'),
              (Icons.translate, 'Language & Region', 'English / العربية regional sizing & metrics'),
              (Icons.auto_awesome, 'Style Preferences', 'Aesthetic DNA, excluded colors & silhouettes'),
            ]),
            const _Section('APP PREFERENCES', [
              (Icons.notifications_outlined, 'Notifications', 'Style alerts, weather triggers & daily briefs'),
              (Icons.privacy_tip_outlined, 'Privacy Settings', 'Chosen encryption, vault visibility & sync'),
              (Icons.phonelink_lock_outlined, 'Device Permissions', 'Camera, studio, photo library & microphone'),
            ]),
            const _Section('MY ACTIVITY', [
              (Icons.checkroom, 'My Wardrobe', '148 archived luxury pieces'),
              (Icons.favorite_border, 'Favorite Outfits', '38 saved combinations & capsules'),
              (Icons.calendar_month_outlined, 'Outfit Calendar', 'Scheduled looks for upcoming occasions'),
              (Icons.history, 'Recently Viewed', 'Recently viewed formulas & silhouettes'),
            ]),
            const _Section('SUPPORT & ABOUT', [
              (Icons.help_outline, 'Help Center & FAQs', 'Stylist AI guidance & wardrobe tagging'),
              (Icons.headset_mic_outlined, 'Contact StyliQ Concierge', '24/7 personal styling support'),
              (Icons.info_outline, 'About StyliQ', 'Version 2.4.0 Haute Atelier Edition'),
              (Icons.description_outlined, 'Terms & Privacy', 'Legal agreements & biometric policy'),
            ]),
            const SizedBox(height: 6),
            Text('ACCOUNT ACTIONS', style: AppTextStyles.caps),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(children: [
                _ActionRow(icon: Icons.logout, label: 'Log Out', color: AppColors.ink),
                const Divider(height: 1, color: AppColors.border, indent: 56),
                _ActionRow(icon: Icons.delete_outline, label: 'Delete Account', color: AppColors.error),
              ]),
            ),
            const SizedBox(height: 22),
            Center(child: Text('ENCRYPTED PERSONAL VAULT', style: AppTextStyles.caps.copyWith(fontSize: 9))),
            const SizedBox(height: 4),
            Center(
              child: Text('StyliQ Haute Couture AI • Release 2.4.0',
                  style: AppTextStyles.body.copyWith(fontSize: 11, color: AppColors.grayText)),
            ),
          ],
        ),
      ),
    );
  }
}

/// Mock settings navigation: rows that have a designed screen push it;
/// the rest show an honest demo snackbar (listed in docs/RUN_GUIDE_AR.md).
void _openSettingsRow(BuildContext context, String label) {
  final Widget? dest = switch (label) {
    'Personal Information' => const EditProfileScreen(),
    'Edit Profile' => const EditProfileScreen(),
    'Themes' => const ThemeGalleryScreen(),
    'Language & Region' => const LanguageSelectionScreen(),
    'Style Preferences' => const MyStyleProfileScreen(),
    'Notifications' => const NotificationsScreen(),
    'Device Permissions' => const CameraPermissionScreen(),
    'My Wardrobe' => const MyWardrobeScreen(),
    'Favorite Outfits' => const EmptyFavoritesScreen(),
    _ => null,
  };
  if (dest != null) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => dest));
  } else {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Demo only: "$label" is not wired in this UI package.')));
  }
}

class _Section extends StatelessWidget {
  const _Section(this.title, this.rows);
  final String title;
  final List<(IconData, String, String)> rows;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: AppTextStyles.caps),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(children: [
            for (var i = 0; i < rows.length; i++) ...[
              if (i > 0) const Divider(height: 1, color: AppColors.border, indent: 56),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => _openSettingsRow(context, rows[i].$2),
                child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                child: Row(children: [
                  Container(
                    width: 34, height: 34,
                    decoration: const BoxDecoration(color: AppColors.cream, shape: BoxShape.circle),
                    child: Icon(rows[i].$1, size: 16, color: AppColors.bronze),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(rows[i].$2, style: AppTextStyles.bodyStrong.copyWith(fontSize: 13)),
                      Text(rows[i].$3, style: AppTextStyles.body.copyWith(fontSize: 11), overflow: TextOverflow.ellipsis),
                    ]),
                  ),
                  const Icon(Icons.chevron_right, size: 18, color: AppColors.grayText),
                ]),
              ),
              ),
            ],
          ]),
        ),
      ]),
    );
  }
}

class _ActionRow extends StatelessWidget {
  const _ActionRow({required this.icon, required this.label, required this.color});
  final IconData icon;
  final String label;
  final Color color;
  @override
  Widget build(BuildContext context) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          if (label == 'Log Out') {
            Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Demo only: account deletion is not wired in this UI package.')));
          }
        },
        child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        child: Row(children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: AppTextStyles.bodyStrong.copyWith(fontSize: 13, color: color))),
          Icon(Icons.chevron_right, size: 18, color: color),
        ]),
      ),
      );
}
