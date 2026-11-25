import 'package:flutter/material.dart';
import 'package:styliq/core/theme/app_colors.dart';
import 'package:styliq/core/theme/app_text_styles.dart';
import 'package:styliq/core/widgets/styliq_widgets.dart';
import 'package:styliq/features/wardrobe/screens/add_new_clothing_screen.dart';

class CameraPermissionScreen extends StatelessWidget {
  const CameraPermissionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ivory,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          children: [
            const Row(
              children: [
                BackCircle(icon: Icons.close),
                Spacer(),
                LanguageToggle(compact: true),
                SizedBox(width: 8),
                CircleAvatar(radius: 16, backgroundImage: AssetImage('assets/images/avatar.jpg')),
              ],
            ),
            const SizedBox(height: 24),
            Center(
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 120, height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.cream,
                      border: Border.all(color: AppColors.border),
                    ),
                  ),
                  Container(
                    width: 64, height: 64,
                    decoration: const BoxDecoration(color: AppColors.ink, shape: BoxShape.circle),
                    child: const Icon(Icons.photo_camera_outlined, size: 28, color: AppColors.white),
                  ),
                  const Positioned(
                    top: -4, right: -4,
                    child: Icon(Icons.auto_awesome, size: 18, color: AppColors.bronze),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const Center(child: ChipPill(label: 'ATELIER VISION AI')),
            const SizedBox(height: 14),
            const Text('Enable Camera for Instant Garment Cataloging',
                style: AppTextStyles.displayMedium, textAlign: TextAlign.center),
            const SizedBox(height: 10),
            const Text(
              'StyliQ utilizes high-precision neural computer vision to analyze fabric weaves, identify precise hex shades, and catalog silhouette structures directly from your studio photographs.',
              style: AppTextStyles.body, textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: AppColors.cream, borderRadius: BorderRadius.circular(22)),
              child: Row(
                children: [
                  const ArchImage(asset: 'assets/images/wardrobe_blouse.jpg', width: 74, height: 74, label: 'COTTON WEAVE', circular: true, labelSize: 7),
                  const SizedBox(width: 8),
                  const ArchImage(asset: 'assets/images/wardrobe_coat.jpg', width: 74, height: 74, label: 'SILHOUETTE', circular: true, labelSize: 7),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          Text('CHROMA', style: AppTextStyles.caps.copyWith(fontSize: 10)),
                          const Spacer(),
                          const Icon(Icons.open_in_full, size: 13, color: AppColors.bronze),
                        ]),
                        const SizedBox(height: 8),
                        const Row(children: [
                          _Dot(AppColors.creamDeep), SizedBox(width: 5),
                          _Dot(AppColors.camel), SizedBox(width: 5),
                          _Dot(AppColors.ink),
                        ]),
                        const SizedBox(height: 8),
                        Text('#C5A880 • 99%', style: AppTextStyles.caps.copyWith(fontSize: 10)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            const _FeatureRow(
              icon: Icons.texture,
              title: 'Automatic Fabric & Texture Recognition',
              body: 'Microscopic grain and weave classification across wool, raw linen, mulberry silk, and denim.',
            ),
            const SizedBox(height: 10),
            const _FeatureRow(
              icon: Icons.palette_outlined,
              title: 'Precise Chroma & Color Harmony Extraction',
              body: 'Accurate hex shade calibration under fluctuating environmental lighting for tailored palette pairings.',
            ),
            const SizedBox(height: 10),
            const _FeatureRow(
              icon: Icons.shield_outlined,
              title: 'Encrypted Private Wardrobe Vault',
              badge: 'On-Device',
              body: 'All cataloged photos remain strictly confidential and encrypted on your personal device.',
            ),
            const SizedBox(height: 20),
            PillButton(label: 'Grant Camera Access', leading: const Icon(Icons.photo_camera_outlined, size: 18, color: AppColors.white), onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AddNewClothingScreen()));
            }),
            const SizedBox(height: 12),
            PillButton(label: 'Select Photos from Gallery Instead', variant: PillVariant.white, leading: const Icon(Icons.photo_library_outlined, size: 18, color: AppColors.ink), onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AddNewClothingScreen()));
            }),
            const SizedBox(height: 14),
            Center(
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.settings_outlined, size: 14, color: AppColors.grayText),
                const SizedBox(width: 6),
                Text('Manage Permissions in Device Settings',
                    style: AppTextStyles.body.copyWith(fontSize: 12, color: AppColors.grayText)),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot(this.color);
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
        width: 12, height: 12,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle, border: Border.all(color: AppColors.border)),
      );
}

class _FeatureRow extends StatelessWidget {
  const _FeatureRow({required this.icon, required this.title, required this.body, this.badge});
  final IconData icon;
  final String title;
  final String body;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          width: 38, height: 38,
          decoration: const BoxDecoration(color: AppColors.cream, shape: BoxShape.circle),
          child: Icon(icon, size: 18, color: AppColors.bronze),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Flexible(child: Text(title, style: AppTextStyles.bodyStrong)),
              if (badge != null) ...[
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(color: AppColors.camelLight, borderRadius: BorderRadius.circular(12)),
                  child: Text(badge!, style: AppTextStyles.caps.copyWith(fontSize: 9)),
                ),
              ],
            ]),
            const SizedBox(height: 4),
            Text(body, style: AppTextStyles.body.copyWith(fontSize: 12)),
          ]),
        ),
      ]),
    );
  }
}
