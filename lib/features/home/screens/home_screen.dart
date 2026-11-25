import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/styliq_widgets.dart';
import '../../profile/screens/profile_screen.dart';
import '../../stylist/screens/ai_stylist_screen.dart';
import '../../wardrobe/screens/empty_favorites_screen.dart';
import '../../wardrobe/screens/my_wardrobe_screen.dart';
import '../data/mock_home_data.dart';

/// Home Screen — Figma node 30-1023 (390 x 2063 scroll content).
/// Static mock data via [MockHomeRepository]; no live services.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.repository = const MockHomeRepository()});

  final MockHomeRepository repository;

  @override
  Widget build(BuildContext context) {
    final data = repository;
    return Scaffold(
      backgroundColor: AppColors.ivory,
      bottomNavigationBar: const StyliQBottomNav(active: StyliQTab.home),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          children: [
            const SizedBox(height: 8),
            _HomeTopBar(),
            const SizedBox(height: 20),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('ATELIER DAILY EDITION', style: AppTextStyles.caps),
                      const SizedBox(height: 6),
                      Text(data.greeting,
                          style: AppTextStyles.headlineSerif.copyWith(fontSize: 27)),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.cloud_outlined,
                              size: 15, color: AppColors.grayText),
                          const SizedBox(width: 5),
                          Flexible(
                            child: Text(data.weatherLine,
                                style: AppTextStyles.body
                                    .copyWith(fontSize: 12, color: AppColors.grayText),
                                overflow: TextOverflow.ellipsis),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const _BellButton(),
              ],
            ),
            const SizedBox(height: 18),
            _HeroCard(data: data),
            const SizedBox(height: 22),
            _SectionHeader(title: 'Wardrobe Studio', action: 'CAPSULE MODE'),
            const SizedBox(height: 12),
            _StudioGrid(tiles: data.studioTiles),
            const SizedBox(height: 22),
            _SectionHeader(title: 'Curated For You', action: 'EXPLORE'),
            const SizedBox(height: 2),
            Text('Algorithmic aesthetic recommendations',
                style: AppTextStyles.body
                    .copyWith(fontSize: 12, color: AppColors.grayText)),
            const SizedBox(height: 12),
            _CuratedRow(looks: data.curated),
            const SizedBox(height: 22),
            _SectionHeader(title: 'Scheduled Ensembles', action: 'Next 3 Days',
                actionIsCaps: false),
            const SizedBox(height: 12),
            for (final e in data.ensembles) ...[
              _EnsembleCard(ensemble: e),
              const SizedBox(height: 10),
            ],
            const SizedBox(height: 6),
            _ProTipCard(title: data.proTipTitle, body: data.proTipBody),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _HomeTopBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                  text: 'StyliQ',
                  style: AppTextStyles.wordmark.copyWith(fontSize: 20)),
              TextSpan(
                  text: ' · Home',
                  style: AppTextStyles.body
                      .copyWith(fontSize: 15, color: AppColors.grayText)),
            ],
          ),
        ),
        const Spacer(),
        const LanguageToggle(),
        const SizedBox(width: 10),
        const CircleAvatar(
          radius: 17,
          backgroundImage: AssetImage('assets/images/avatar.jpg'),
        ),
      ],
    );
  }
}

class _BellButton extends StatelessWidget {
  const _BellButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      decoration: const BoxDecoration(
          color: AppColors.white, shape: BoxShape.circle),
      child: Stack(
        alignment: Alignment.center,
        children: [
          const Icon(Icons.notifications_outlined,
              size: 20, color: AppColors.inkSoft),
          Positioned(
            top: 9,
            right: 10,
            child: Container(
              width: 6,
              height: 6,
              decoration: const BoxDecoration(
                  color: AppColors.camel, shape: BoxShape.circle),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.data});
  final MockHomeRepository data;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(26)),
            child: SizedBox(
              height: 300,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset('assets/images/splash_cashmere.jpg',
                      fit: BoxFit.cover),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0x00000000), Color(0x99000000)],
                        stops: [0.45, 1.0],
                      ),
                    ),
                  ),
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 7),
                      decoration: BoxDecoration(
                        color: AppColors.white.withValues(alpha: 0.92),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.auto_awesome,
                              size: 13, color: AppColors.bronze),
                          const SizedBox(width: 5),
                          Text(data.styleTag,
                              style: AppTextStyles.label.copyWith(fontSize: 12)),
                        ],
                      ),
                    ),
                  ),
                  const Positioned(
                    top: 12,
                    right: 12,
                    child: CircleAvatar(
                      radius: 16,
                      backgroundColor: AppColors.white,
                      child: Icon(Icons.bookmark_border,
                          size: 16, color: AppColors.inkSoft),
                    ),
                  ),
                  Positioned(
                    left: 14,
                    right: 14,
                    bottom: 12,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 9, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.camelLight,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(data.pickChip,
                                  style: AppTextStyles.caps
                                      .copyWith(color: AppColors.bronze, fontSize: 9)),
                            ),
                            const SizedBox(width: 8),
                            const Icon(Icons.calendar_today_outlined,
                                size: 12, color: AppColors.white),
                            const SizedBox(width: 4),
                            Flexible(
                              child: Text(data.pickOccasion,
                                  style: AppTextStyles.body.copyWith(
                                      fontSize: 11, color: AppColors.white),
                                  overflow: TextOverflow.ellipsis),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(data.pickTitle,
                            style: AppTextStyles.headlineSerif.copyWith(
                                fontSize: 22, color: AppColors.white)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text('PALETTE\nMATCH',
                        style: AppTextStyles.caps.copyWith(height: 1.3)),
                    const SizedBox(width: 14),
                    for (final p in data.palette) ...[
                      _PaletteDot(label: p),
                      const SizedBox(width: 8),
                    ],
                  ],
                ),
                const SizedBox(height: 14),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 2.4,
                  children: [
                    for (final piece in data.pieces) _PieceChip(piece: piece),
                  ],
                ),
                const SizedBox(height: 14),
                PillButton(
                  label: 'View Outfit Details',
                  showArrow: true,
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PaletteDot extends StatelessWidget {
  const _PaletteDot({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    final dot = switch (label) {
      'Camel' => AppColors.camel,
      'Charcoal' => AppColors.inkSoft,
      _ => AppColors.creamDeep,
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.ivory,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(color: dot, shape: BoxShape.circle)),
          const SizedBox(width: 6),
          Text(label, style: AppTextStyles.label.copyWith(fontSize: 11)),
        ],
      ),
    );
  }
}

class _PieceChip extends StatelessWidget {
  const _PieceChip({required this.piece});
  final OutfitPiece piece;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.ivory,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const Icon(Icons.checkroom_outlined,
              size: 18, color: AppColors.bronze),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(piece.name,
                    style: AppTextStyles.bodyStrong.copyWith(fontSize: 11),
                    overflow: TextOverflow.ellipsis),
                Text(piece.detail,
                    style: AppTextStyles.body
                        .copyWith(fontSize: 10, color: AppColors.grayText),
                    overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(
      {required this.title, required this.action, this.actionIsCaps = true});
  final String title;
  final String action;
  final bool actionIsCaps;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(title, style: AppTextStyles.headlineSerif.copyWith(fontSize: 21)),
        const Spacer(),
        Text(action,
            style: actionIsCaps
                ? AppTextStyles.caps
                : AppTextStyles.body
                    .copyWith(fontSize: 12, color: AppColors.grayText)),
      ],
    );
  }
}

class _StudioGrid extends StatelessWidget {
  const _StudioGrid({required this.tiles});
  final List<StudioTile> tiles;

  static const _icons = [
    Icons.checkroom_outlined,
    Icons.auto_awesome,
    Icons.photo_camera_outlined,
    Icons.calendar_month_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.15,
      children: [
        for (var i = 0; i < tiles.length; i++)
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor:
                      i == 0 ? AppColors.camelLight : AppColors.creamDeep,
                  child: Icon(_icons[i], size: 17, color: AppColors.bronze),
                ),
                const Spacer(),
                Text(tiles[i].title,
                    style: AppTextStyles.bodyStrong.copyWith(fontSize: 15)),
                const SizedBox(height: 2),
                Text(tiles[i].subtitle,
                    style: AppTextStyles.body
                        .copyWith(fontSize: 11, color: AppColors.grayText),
                    overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
      ],
    );
  }
}

class _CuratedRow extends StatelessWidget {
  const _CuratedRow({required this.looks});
  final List<CuratedLook> looks;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: looks.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, i) {
          final look = looks[i];
          return Container(
            width: 170,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(20)),
                  child: SizedBox(
                    height: 130,
                    width: double.infinity,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(look.image, fit: BoxFit.cover),
                        Positioned(
                          top: 8,
                          left: 8,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.white.withValues(alpha: 0.92),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.star_outline,
                                    size: 11, color: AppColors.bronze),
                                const SizedBox(width: 3),
                                Text('${look.matchPct}% Match',
                                    style: AppTextStyles.label
                                        .copyWith(fontSize: 10)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(look.tag,
                          style: AppTextStyles.caps.copyWith(fontSize: 9)),
                      const SizedBox(height: 3),
                      Text(look.title,
                          style: AppTextStyles.bodyStrong.copyWith(fontSize: 13),
                          overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 2),
                      Text(look.detail,
                          style: AppTextStyles.body.copyWith(
                              fontSize: 10, color: AppColors.grayText),
                          overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _EnsembleCard extends StatelessWidget {
  const _EnsembleCard({required this.ensemble});
  final ScheduledEnsemble ensemble;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: AppColors.creamDeep,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(ensemble.weekday,
                    style: AppTextStyles.caps.copyWith(fontSize: 8)),
                Text(ensemble.day,
                    style: AppTextStyles.bodyStrong.copyWith(fontSize: 16)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(ensemble.title,
                    style: AppTextStyles.bodyStrong.copyWith(fontSize: 14),
                    overflow: TextOverflow.ellipsis),
                const SizedBox(height: 2),
                Text(ensemble.detail,
                    style: AppTextStyles.body
                        .copyWith(fontSize: 11, color: AppColors.grayText),
                    overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          const CircleAvatar(
            radius: 14,
            backgroundColor: AppColors.creamDeep,
            child: Icon(Icons.chevron_right, size: 16, color: AppColors.inkSoft),
          ),
        ],
      ),
    );
  }
}

class _ProTipCard extends StatelessWidget {
  const _ProTipCard({required this.title, required this.body});
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.camelLight,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.lightbulb_outline,
                  size: 17, color: AppColors.bronze),
              const SizedBox(width: 6),
              Text(title, style: AppTextStyles.bodyStrong.copyWith(fontSize: 14)),
            ],
          ),
          const SizedBox(height: 8),
          Text(body,
              style:
                  AppTextStyles.body.copyWith(fontSize: 12, height: 1.45)),
        ],
      ),
    );
  }
}

enum StyliQTab { home, wardrobe, stylist, saved, profile }

/// Bottom navigation bar shared by the main sections
/// (Figma: HOME / WARDROBE / STYLIST / SAVED / Profile).
class StyliQBottomNav extends StatelessWidget {
  const StyliQBottomNav({super.key, required this.active});
  final StyliQTab active;

  @override
  Widget build(BuildContext context) {
    const items = [
      (StyliQTab.home, Icons.home_outlined, 'HOME'),
      (StyliQTab.wardrobe, Icons.checkroom_outlined, 'WARDROBE'),
      (StyliQTab.stylist, Icons.auto_awesome, 'STYLIST'),
      (StyliQTab.saved, Icons.bookmark_border, 'SAVED'),
      (StyliQTab.profile, Icons.person_outline, 'Profile'),
    ];
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            for (final (tab, icon, label) in items)
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: tab == active ? null : () => _goToTab(context, tab),
                child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon,
                      size: 22,
                      color: tab == active
                          ? AppColors.ink
                          : AppColors.grayText),
                  const SizedBox(height: 3),
                  Text(label,
                      style: AppTextStyles.caps.copyWith(
                        fontSize: 9,
                        color: tab == active
                            ? AppColors.ink
                            : AppColors.grayText,
                      )),
                ],
              ),
              ),
          ],
        ),
      ),
    );
  }

  /// Mock tab navigation: swaps the section with pushReplacement, no live data.
  static void _goToTab(BuildContext context, StyliQTab tab) {
    final Widget dest = switch (tab) {
      StyliQTab.home => const HomeScreen(),
      StyliQTab.wardrobe => const MyWardrobeScreen(),
      StyliQTab.stylist => const AiStylistScreen(),
      StyliQTab.saved => const EmptyFavoritesScreen(),
      StyliQTab.profile => const ProfileScreen(),
    };
    Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => dest));
  }
}
