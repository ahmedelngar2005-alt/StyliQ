import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/styliq_widgets.dart';
import 'ai_clothing_analysis_screen.dart';

/// Add New Clothing — Figma node 2-7058.
/// Static mock data; intake channels are inert demo controls, no live services.
class AddNewClothingScreen extends StatelessWidget {
  const AddNewClothingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ivory,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          children: [
            const SizedBox(height: 8),
            Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.of(context).maybePop(),
                  child: Container(
                    width: 40, height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      border: Border.all(color: AppColors.border),
                    ),
                    child: const Icon(Icons.arrow_back, size: 18),
                  ),
                ),
                const SizedBox(width: 12),
                Text('Add Clothing',
                    style: AppTextStyles.headlineSerif.copyWith(fontSize: 21)),
                const Spacer(),
                const LanguageToggle(),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                const Icon(Icons.circle, size: 7, color: AppColors.bronze),
                const SizedBox(width: 5),
                Text('DIGITAL WARDROBE INTAKE', style: AppTextStyles.caps),
              ],
            ),
            const SizedBox(height: 10),
            Text('Capture or Upload Garment',
                style: AppTextStyles.headlineSerif.copyWith(fontSize: 27, height: 1.15)),
            const SizedBox(height: 8),
            Text(
              'Photograph your piece against a clean, neutral background for optimal '
              'AI fabric and color detection.',
              style: AppTextStyles.body.copyWith(fontSize: 13.5, color: AppColors.body, height: 1.45),
            ),
            const SizedBox(height: 16),
            Text('INTAKE CHANNELS', style: AppTextStyles.caps),
            const SizedBox(height: 10),
            const _IntakeRow(
              icon: Icons.photo_camera_outlined,
              title: 'Take Photo',
              chip: 'Instant',
              subtitle: 'Instant shutter with AI auto-alignment...',
            ),
            const SizedBox(height: 10),
            const _IntakeRow(
              icon: Icons.photo_library_outlined,
              title: 'Upload from Gallery',
              subtitle: 'Select high-resolution photos from...',
            ),
            const SizedBox(height: 10),
            const _IntakeRow(
              icon: Icons.collections_outlined,
              title: 'Batch Multi-Item Upload',
              chip: 'Up to 10',
              subtitle: 'Upload up to 10 garments at once for...',
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Text('STAGED DRAFT', style: AppTextStyles.caps),
                const SizedBox(width: 5),
                const Icon(Icons.circle, size: 6, color: AppColors.bronze),
                const Spacer(),
                Text('1 item buffered',
                    style: AppTextStyles.label.copyWith(fontSize: 11, color: AppColors.hint)),
              ],
            ),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.border),
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 210,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset('assets/images/wardrobe_blouse.jpg', fit: BoxFit.cover),
                        Align(
                          alignment: Alignment.topLeft,
                          child: Container(
                            margin: const EdgeInsets.all(10),
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.92),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.auto_awesome, size: 12, color: AppColors.bronze),
                                const SizedBox(width: 4),
                                Text('Ready for AI Scan',
                                    style: AppTextStyles.label.copyWith(fontSize: 11)),
                              ],
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.topRight,
                          child: Container(
                            margin: const EdgeInsets.all(10),
                            width: 22, height: 22,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.92),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Icon(Icons.check_box_outline_blank, size: 14),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text('Ivory Cotton Tee',
                                  style: AppTextStyles.headlineSerif.copyWith(fontSize: 19)),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.photo_camera_outlined, size: 13, color: AppColors.ink),
                                  const SizedBox(width: 4),
                                  Text('Retake', style: AppTextStyles.label.copyWith(fontSize: 11.5)),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text('Neutral backdrop confirmed (98% confidence)',
                            style: AppTextStyles.body.copyWith(fontSize: 12, color: AppColors.hint)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.camelLight,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CircleAvatar(
                    radius: 15,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.lightbulb_outline, size: 16, color: AppColors.bronze),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text('Atelier Pro-Tip',
                                  style: AppTextStyles.headlineSerif.copyWith(fontSize: 16)),
                            ),
                            const Icon(Icons.arrow_forward, size: 15, color: AppColors.bronze),
                          ],
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'Lay garments flat or hang on a wooden hanger for precise '
                          'silhouette detection and weave characterization.',
                          style: AppTextStyles.body.copyWith(fontSize: 12.5, color: AppColors.body, height: 1.4),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 54,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.ink,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(27)),
                ),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const AiClothingAnalysisScreen(),
                    ),
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.auto_awesome, size: 16, color: AppColors.camelLight),
                    const SizedBox(width: 8),
                    Text('Analyze Garment with AI',
                        style: AppTextStyles.button.copyWith(color: Colors.white)),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward, size: 16, color: Colors.white),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: TextButton.icon(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const AiClothingAnalysisScreen())),
                icon: const Icon(Icons.playlist_add, size: 16, color: AppColors.ink),
                label: Text('Enter Details Manually',
                    style: AppTextStyles.label.copyWith(fontSize: 13, color: AppColors.ink)),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _IntakeRow extends StatelessWidget {
  const _IntakeRow({required this.icon, required this.title, required this.subtitle, this.chip});
  final IconData icon;
  final String title;
  final String subtitle;
  final String? chip;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const AiClothingAnalysisScreen())),
      child: Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          const SizedBox(width: 2),
          CircleAvatar(
            radius: 21,
            backgroundColor: AppColors.cream,
            child: Icon(icon, size: 19, color: AppColors.ink),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(title,
                          style: AppTextStyles.headlineSerif.copyWith(fontSize: 15.5),
                          overflow: TextOverflow.ellipsis),
                    ),
                    if (chip != null) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppColors.camelLight,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(chip!,
                            style: AppTextStyles.label.copyWith(fontSize: 9.5, color: AppColors.bronze)),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 2),
                Text(subtitle,
                    style: AppTextStyles.body.copyWith(fontSize: 12, color: AppColors.body),
                    overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const CircleAvatar(
            radius: 14,
            backgroundColor: AppColors.cream,
            child: Icon(Icons.arrow_forward, size: 14, color: AppColors.ink),
          ),
        ],
      ),
      ),
    );
  }
}
