import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

/// AI Clothing Analysis — Figma node 2-7452.
/// Static mock of the analysis state; values describe the displayed replacement
/// photo (white cotton tee). Clearly labeled demo simulation, no live AI.
class AiClothingAnalysisScreen extends StatelessWidget {
  const AiClothingAnalysisScreen({super.key});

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
                Text('Ai Analysis',
                    style: AppTextStyles.headlineSerif.copyWith(fontSize: 21)),
                const Spacer(),
                GestureDetector(
                  onTap: () => Navigator.of(context).maybePop(),
                  child: Container(
                    width: 34, height: 34,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      border: Border.all(color: AppColors.border),
                    ),
                    child: const Icon(Icons.close, size: 16),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.circle, size: 7, color: AppColors.bronze),
                const SizedBox(width: 5),
                Text('AI VISION ATELIER', style: AppTextStyles.caps),
              ],
            ),
            const SizedBox(height: 12),
            // Scan image
            ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: SizedBox(
                height: 300,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset('assets/images/wardrobe_blouse.jpg', fit: BoxFit.cover),
                    // scan crosshair
                    Center(
                      child: Container(
                        width: 56, height: 56,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white.withValues(alpha: 0.9), width: 1.4),
                          color: Colors.black.withValues(alpha: 0.18),
                        ),
                        child: const Icon(Icons.auto_awesome, size: 20, color: Colors.white),
                      ),
                    ),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _ScanTag(lines: const ['FABRIC_DETECT:', '99.2%']),
                            const SizedBox(width: 8),
                            _ScanTag(lines: const ['COLOR_CHROMA:', 'EXACT']),
                          ],
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomLeft,
                      child: Container(
                        margin: const EdgeInsets.all(12),
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.ink,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.circle, size: 6, color: AppColors.camelLight),
                            const SizedBox(width: 5),
                            Text('WEAVE_SCAN // ISO-940',
                                style: AppTextStyles.caps.copyWith(fontSize: 9.5, color: Colors.white)),
                          ],
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Container(
                        margin: const EdgeInsets.all(12),
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.92),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text('3000 DPI', style: AppTextStyles.label.copyWith(fontSize: 11)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            // Analyzing card
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.cream,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.blur_circular, size: 16, color: AppColors.bronze),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text('StyliQ is analyzing your clothing...',
                            style: AppTextStyles.headlineSerif.copyWith(fontSize: 15.5),
                            overflow: TextOverflow.ellipsis),
                      ),
                      Text('78%',
                          style: AppTextStyles.headlineSerif.copyWith(fontSize: 15.5)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: const LinearProgressIndicator(
                      value: 0.78,
                      minHeight: 6,
                      backgroundColor: AppColors.border,
                      valueColor: AlwaysStoppedAnimation(AppColors.camel),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.auto_awesome, size: 13, color: AppColors.bronze),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Deconstructing weave, color harmony & capsule synergy',
                          style: AppTextStyles.body.copyWith(fontSize: 12, color: AppColors.body),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text('Demo simulation - no live AI connected',
                      style: AppTextStyles.label.copyWith(fontSize: 10.5, color: AppColors.hint)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text('REAL-TIME AI DETECTION STREAM',
                      style: AppTextStyles.caps.copyWith(fontSize: 10.5)),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.camelLight,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text('8 Properties\nSynthesized',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.label.copyWith(fontSize: 10, color: AppColors.bronze, height: 1.2)),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const _PropertyRow(icon: Icons.checkroom, label: 'Category', value: 'Tops → Cotton Tee', confirmed: true),
            const _PropertyRow(icon: Icons.circle, label: 'Main Color', value: 'Ivory White (#F7F4EB)', confirmed: true),
            const _PropertyRow(icon: Icons.brush_outlined, label: 'Secondary Color', value: 'Neutral Studio Backdrop', confirmed: true),
            const _PropertyRow(icon: Icons.texture, label: 'Pattern', value: 'Solid Knit', confirmed: true),
            const _PropertyRow(icon: Icons.settings_suggest_outlined, label: 'Material', value: '100% Organic Cotton', confirmed: false),
            const _PropertyRow(icon: Icons.home_outlined, label: 'Style Vibe', value: 'Clean Minimalist / Casual', confirmed: false),
            const _PropertyRow(icon: Icons.wb_sunny_outlined, label: 'Seasonality', value: 'All-Season Essential', confirmed: false),
            const _PropertyRow(icon: Icons.calendar_month_outlined, label: 'Occasions', value: 'Weekend Casual, Everyday', confirmed: false, showDivider: false),
            const SizedBox(height: 16),
            SizedBox(
              height: 50,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  backgroundColor: AppColors.cream,
                  side: BorderSide.none,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                ),
                onPressed: () => Navigator.of(context).maybePop(),
                icon: const Icon(Icons.cancel_outlined, size: 16, color: AppColors.ink),
                label: Text('Cancel Analysis',
                    style: AppTextStyles.button.copyWith(color: AppColors.ink, fontSize: 13.5)),
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: Text('Encrypted wardrobe telemetry • Private vault preservation',
                  style: AppTextStyles.label.copyWith(fontSize: 10.5, color: AppColors.hint)),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _ScanTag extends StatelessWidget {
  const _ScanTag({required this.lines});
  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final l in lines)
            Text(l, style: AppTextStyles.caps.copyWith(fontSize: 8.5, color: AppColors.ink)),
        ],
      ),
    );
  }
}

class _PropertyRow extends StatelessWidget {
  const _PropertyRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.confirmed,
    this.showDivider = true,
  });

  final IconData icon;
  final String label;
  final String value;
  final bool confirmed;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 9),
          child: Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: AppColors.cream,
                child: Icon(icon, size: 15, color: AppColors.bronze),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label,
                        style: AppTextStyles.body.copyWith(fontSize: 11, color: AppColors.hint)),
                    const SizedBox(height: 1),
                    Text(value,
                        style: AppTextStyles.bodyStrong.copyWith(fontSize: 14.5),
                        overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: confirmed ? Colors.white : AppColors.camelLight,
                  borderRadius: BorderRadius.circular(12),
                  border: confirmed ? Border.all(color: AppColors.border) : null,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(confirmed ? Icons.check_circle : Icons.auto_awesome,
                        size: 11, color: AppColors.bronze),
                    const SizedBox(width: 3),
                    Text(confirmed ? 'Confirmed' : 'Identified',
                        style: AppTextStyles.label.copyWith(fontSize: 10, color: AppColors.bronze)),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (showDivider) const Divider(height: 1, color: AppColors.border),
      ],
    );
  }
}
