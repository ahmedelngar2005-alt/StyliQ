import 'package:flutter/material.dart';
import 'package:styliq/core/theme/app_colors.dart';
import 'package:styliq/core/theme/app_text_styles.dart';
import 'package:styliq/core/widgets/styliq_widgets.dart';
import 'package:styliq/features/wardrobe/screens/my_wardrobe_screen.dart';

class NetworkErrorScreen extends StatefulWidget {
  const NetworkErrorScreen({super.key});

  @override
  State<NetworkErrorScreen> createState() => _NetworkErrorScreenState();
}

class _NetworkErrorScreenState extends State<NetworkErrorScreen> {
  bool _retrying = false;

  Future<void> _retry() async {
    setState(() => _retrying = true);
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    setState(() => _retrying = false);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Still offline (demo): reconnect the network to sync the vault.')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.ivory,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          children: [
            Row(
              children: [
                const BackCircle(icon: Icons.close),
                const LanguageToggle(compact: true),
                const SizedBox(width: 8),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                const SizedBox(width: 42),
                const Expanded(
                  child: Center(child: Text('Atelier Connection', style: AppTextStyles.bodyStrong, maxLines: 1)),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                  decoration: BoxDecoration(color: AppColors.camelLight, borderRadius: BorderRadius.circular(18)),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    const Icon(Icons.bolt, size: 12, color: AppColors.bronze),
                    const SizedBox(width: 4),
                    Text('CACHED SYNC', style: AppTextStyles.caps.copyWith(fontSize: 9)),
                  ]),
                ),
              ],
            ),
            const SizedBox(height: 28),
            Center(
              child: Container(
                width: 150, height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.cream,
                  border: Border.all(color: AppColors.border),
                ),
                child: const Center(child: Icon(Icons.wifi_off_rounded, size: 52, color: AppColors.bronze)),
              ),
            ),
            const SizedBox(height: 20),
            const Center(child: ChipPill(label: 'SYSTEM OFFLINE • TELEMETRY PAUSED', icon: Icons.sensors_off)),
            const SizedBox(height: 16),
            const Text('Wardrobe Vault Disconnected', style: AppTextStyles.displayMedium, textAlign: TextAlign.center),
            const SizedBox(height: 10),
            const Text(
              'Unable to reach the StyliQ neural styling servers. Please check your cellular data or Wi-Fi connection to synchronize your capsule and generate live outfit recommendations.',
              style: AppTextStyles.body, textAlign: TextAlign.center,
            ),
            const SizedBox(height: 22),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Container(
                      width: 34, height: 34,
                      decoration: const BoxDecoration(color: AppColors.camelLight, shape: BoxShape.circle),
                      child: const Icon(Icons.check_circle_outline, size: 18, color: AppColors.bronze),
                    ),
                    const SizedBox(width: 10),
                    const Expanded(child: Text('Offline Mode Active', style: AppTextStyles.bodyStrong)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                      decoration: BoxDecoration(color: AppColors.cream, borderRadius: BorderRadius.circular(14)),
                      child: Text('Synced 14m ago', style: AppTextStyles.caps.copyWith(fontSize: 9)),
                    ),
                  ]),
                  const SizedBox(height: 10),
                  const Text(
                    'You can still view your 148 locally archived wardrobe pieces and previously downloaded outfit formulas.',
                    style: AppTextStyles.body,
                  ),
                  const SizedBox(height: 12),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ArchImage(asset: 'assets/images/wardrobe_coat.jpg', width: 104, height: 118, label: 'UTILITY COAT', circular: true, labelSize: 8),
                      ArchImage(asset: 'assets/images/wardrobe_blouse.jpg', width: 104, height: 118, label: 'WHITE TEE', circular: true, labelSize: 8),
                      ArchImage(asset: 'assets/images/wardrobe_bag.jpg', width: 104, height: 118, label: 'ATELIER TOTE', circular: true, labelSize: 8),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            PillButton(
              label: _retrying ? 'Retrying…' : 'Try Reconnecting',
              leading: const Icon(Icons.refresh, size: 18, color: AppColors.white),
              onPressed: _retrying ? () {} : _retry,
            ),
            const SizedBox(height: 12),
            PillButton(label: 'Explore Cached Wardrobe', variant: PillVariant.white, leading: const Icon(Icons.checkroom, size: 18, color: AppColors.ink), onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const MyWardrobeScreen()));
            }),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(color: AppColors.cream, borderRadius: BorderRadius.circular(18)),
              child: Column(children: [
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Container(width: 7, height: 7, decoration: const BoxDecoration(color: AppColors.bronze, shape: BoxShape.circle)),
                  const SizedBox(width: 8),
                  Text('Paris Atelier Neural Node', style: AppTextStyles.caps.copyWith(fontSize: 9)),
                ]),
                const SizedBox(height: 4),
                Text('Server Status: Operational • Retry Code #STQ-408',
                    style: AppTextStyles.body.copyWith(fontSize: 11, color: AppColors.grayText)),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}
