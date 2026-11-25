import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/styliq_widgets.dart';

/// Notifications — Figma node 2-6500 (390 x 1292 scroll content).
/// Static mock inbox; no live services.
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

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
                Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    border: Border.all(color: AppColors.border),
                  ),
                  child: const Icon(Icons.arrow_back, size: 18),
                ),
                const SizedBox(width: 12),
                Text('Notifications',
                    style: AppTextStyles.headlineSerif.copyWith(fontSize: 21)),
                const Spacer(),
                const LanguageToggle(),
                const SizedBox(width: 8),
                const CircleAvatar(
                  radius: 17,
                  backgroundImage: AssetImage('assets/images/avatar.jpg'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text('Inbox', style: AppTextStyles.headlineSerif.copyWith(fontSize: 28)),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppColors.camelLight,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text('2 New',
                      style: AppTextStyles.label.copyWith(fontSize: 10.5, color: AppColors.bronze)),
                ),
                const Spacer(),
                Text('Mark all as read',
                    style: AppTextStyles.label.copyWith(fontSize: 11.5, color: AppColors.ink)),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 36,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  _InboxPill(label: 'All', count: 4, active: true),
                  _InboxPill(label: 'Outfits'),
                  _InboxPill(label: 'Weather'),
                  _InboxPill(label: 'Wardrobe'),
                ],
              ),
            ),
            const SizedBox(height: 14),
            const _NotificationCard(
              icon: Icons.auto_awesome,
              tag: 'Curated Edit',
              time: '10m ago',
              unread: true,
              title: "Curated Look for Tonight's Dinner Gala",
              body: 'Based on your 8 PM calendar invite, StyliQ generated an...',
              inner: _LookPreview(),
            ),
            const SizedBox(height: 12),
            const _NotificationCard(
              icon: Icons.cloudy_snowing,
              tag: 'Climate Sync',
              time: '2h ago',
              unread: true,
              title: 'Sudden Rain in Paris: 14°C Forecasted',
              body: 'We swapped your suede loafers for water-resistant Chelsea boots in today\'s rotation.',
              inner: _WeatherStrip(),
            ),
            const SizedBox(height: 12),
            const _NotificationCard(
              icon: Icons.calendar_month_outlined,
              tag: 'Schedule Ready',
              time: 'Yesterday',
              unread: false,
              title: "Tomorrow's Schedule Ready",
              body: 'Executive Creative Meeting scheduled for 10:00 AM. 3 pieces pre-steamed and confirmed.',
              inner: _WardrobeStrip(),
            ),
            const SizedBox(height: 12),
            const _NotificationCard(
              icon: Icons.dry_cleaning,
              tag: 'Digital Wardrobe',
              time: '2 days ago',
              unread: false,
              title: '3 New Items Tagged Successfully',
              body: 'AI identified fabric compositions and auto-categorized your cashmere knits.',
              inner: _TaggedStrip(),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.cream,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 18,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.tune, size: 16, color: AppColors.ink),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Styling Alert Settings',
                            style: AppTextStyles.bodyStrong.copyWith(fontSize: 14)),
                        Text('Manage push & calendar alerts',
                            style: AppTextStyles.body.copyWith(fontSize: 11.5, color: AppColors.body)),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: AppColors.hint),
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

class _InboxPill extends StatelessWidget {
  const _InboxPill({required this.label, this.count, this.active = false});
  final String label;
  final int? count;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: active ? AppColors.ink : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: active ? AppColors.ink : AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label,
              style: AppTextStyles.label.copyWith(
                  fontSize: 12, color: active ? Colors.white : AppColors.ink)),
          if (count != null) ...[
            const SizedBox(width: 4),
            Text('($count)',
                style: AppTextStyles.label.copyWith(
                    fontSize: 12, color: active ? Colors.white : AppColors.ink)),
          ],
        ],
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({
    required this.icon,
    required this.tag,
    required this.time,
    required this.unread,
    required this.title,
    required this.body,
    this.inner,
  });

  final IconData icon;
  final String tag;
  final String time;
  final bool unread;
  final String title;
  final String body;
  final Widget? inner;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: AppColors.cream,
                child: Icon(icon, size: 16, color: AppColors.bronze),
              ),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.camelLight,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(tag,
                    style: AppTextStyles.label.copyWith(fontSize: 10, color: AppColors.bronze)),
              ),
              const Spacer(),
              if (unread) ...[
                const Icon(Icons.circle, size: 7, color: AppColors.bronze),
                const SizedBox(width: 4),
              ],
              Text(time,
                  style: AppTextStyles.label.copyWith(fontSize: 10.5, color: AppColors.hint)),
            ],
          ),
          const SizedBox(height: 10),
          Text(title, style: AppTextStyles.headlineSerif.copyWith(fontSize: 18, height: 1.2)),
          const SizedBox(height: 5),
          Text(body,
              style: AppTextStyles.body.copyWith(fontSize: 12.5, color: AppColors.body, height: 1.4)),
          if (inner != null) ...[
            const SizedBox(height: 10),
            inner!,
          ],
        ],
      ),
    );
  }
}

class _LookPreview extends StatelessWidget {
  const _LookPreview();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset('assets/images/wardrobe_coat.jpg', width: 46, height: 46, fit: BoxFit.cover),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Olive Jacket & Cotton Tee',
                    style: AppTextStyles.bodyStrong.copyWith(fontSize: 12.5),
                    overflow: TextOverflow.ellipsis),
                Text('3 pieces matched',
                    style: AppTextStyles.body.copyWith(fontSize: 11, color: AppColors.hint)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.ink,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('View Look',
                    style: AppTextStyles.label.copyWith(fontSize: 11, color: Colors.white)),
                const SizedBox(width: 4),
                const Icon(Icons.arrow_forward, size: 11, color: Colors.white),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WeatherStrip extends StatelessWidget {
  const _WeatherStrip();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const Icon(Icons.thermostat, size: 15, color: AppColors.bronze),
          const SizedBox(width: 6),
          Expanded(
            child: Text('14°C · Rain shower at 4 PM',
                style: AppTextStyles.label.copyWith(fontSize: 11.5)),
          ),
          Text('Update Look',
              style: AppTextStyles.label.copyWith(fontSize: 11.5, color: AppColors.bronze)),
        ],
      ),
    );
  }
}

class _WardrobeStrip extends StatelessWidget {
  const _WardrobeStrip();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset('assets/images/wardrobe_blouse.jpg', width: 30, height: 30, fit: BoxFit.cover),
          ),
          const SizedBox(width: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset('assets/images/wardrobe_pants.jpg', width: 30, height: 30, fit: BoxFit.cover),
          ),
          const Spacer(),
          Text('Check Wardrobe',
              style: AppTextStyles.label.copyWith(fontSize: 11.5, color: AppColors.ink)),
        ],
      ),
    );
  }
}

class _TaggedStrip extends StatelessWidget {
  const _TaggedStrip();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const Icon(Icons.done_all, size: 14, color: AppColors.bronze),
          const SizedBox(width: 6),
          Expanded(
            child: Text('Synced to Capsule Fall',
                style: AppTextStyles.label.copyWith(fontSize: 11.5)),
          ),
          Text('View Closet',
              style: AppTextStyles.label.copyWith(fontSize: 11.5, color: AppColors.ink)),
        ],
      ),
    );
  }
}
