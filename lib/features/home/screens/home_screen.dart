import 'package:flutter/material.dart';

import '../../../core/locale/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/styliq_widgets.dart';
import '../../notifications/screens/notifications_screen.dart';
import '../../profile/screens/profile_screen.dart';
import '../../stylist/screens/ai_stylist_screen.dart';
import '../../stylist/screens/choose_occasion_screen.dart';
import '../../wardrobe/screens/add_new_clothing_screen.dart';
import '../../wardrobe/screens/clothing_details_screen.dart';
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
    final l10n = AppL10n.of(context);
    final ar = l10n.isArabic;
    final data = repository;
    return Scaffold(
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
                      Text(
                        l10n.tr('ATELIER DAILY EDITION', 'إصدار الأتيليه اليومي'),
                        style: l10n.caps,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        data.greeting(isArabic: ar),
                        style: l10n.style(AppTextStyles.headlineSerif.copyWith(fontSize: 27)),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.cloud_outlined,
                              size: 15, color: AppColors.grayText),
                          const SizedBox(width: 5),
                          Flexible(
                            child: Text(
                              data.weatherLine(isArabic: ar),
                              style: l10n.style(AppTextStyles.body
                                  .copyWith(fontSize: 12, color: AppColors.grayText)),
                              overflow: TextOverflow.ellipsis,
                            ),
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
            _SectionHeader(
              title: l10n.tr('Wardrobe Studio', 'استوديو الخزانة'),
              action: l10n.tr('CAPSULE MODE', 'وضع الكبسولة'),
              onActionTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const MyWardrobeScreen()),
              ),
            ),
            const SizedBox(height: 12),
            _StudioGrid(tiles: data.studioTiles(isArabic: ar)),
            const SizedBox(height: 22),
            _SectionHeader(
              title: l10n.tr('Curated For You', 'مختارات لك'),
              action: l10n.tr('EXPLORE', 'استكشف'),
              onActionTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const ChooseOccasionScreen()),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              l10n.tr('Algorithmic aesthetic recommendations', 'توصيات جمالية ذكية مخصصة لك'),
              style: l10n.style(AppTextStyles.body
                  .copyWith(fontSize: 12, color: AppColors.grayText)),
            ),
            const SizedBox(height: 12),
            _CuratedRow(looks: data.curated(isArabic: ar)),
            const SizedBox(height: 22),
            _SectionHeader(
              title: l10n.tr('Scheduled Ensembles', 'إطلالات مجدولة'),
              action: l10n.tr('Next 3 Days', 'الأيام ٣ القادمة'),
              actionIsCaps: false,
            ),
            const SizedBox(height: 12),
            for (final e in data.ensembles(isArabic: ar)) ...[
              _EnsembleCard(ensemble: e),
              const SizedBox(height: 10),
            ],
            const SizedBox(height: 6),
            _ProTipCard(
              title: data.proTipTitle(isArabic: ar),
              body: data.proTipBody(isArabic: ar),
            ),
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
    final l10n = AppL10n.of(context);
    return Row(
      children: [
        Flexible(
          child: RichText(
            overflow: TextOverflow.ellipsis,
            text: TextSpan(
              children: [
                TextSpan(
                    text: 'StyliQ',
                    style: AppTextStyles.wordmark.copyWith(fontSize: 20)),
                TextSpan(
                    text: l10n.tr(' · Home', ' · الرئيسية'),
                    style: l10n.style(AppTextStyles.body
                        .copyWith(fontSize: 15, color: AppColors.grayText))),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        const LanguageToggle(),
        const SizedBox(width: 10),
        const AvatarButton(radius: 17),
      ],
    );
  }
}

class _BellButton extends StatelessWidget {
  const _BellButton();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const NotificationsScreen()),
      ),
      child: Container(
        width: 38,
        height: 38,
        decoration: const BoxDecoration(
            color: AppColors.white, shape: BoxShape.circle),
        child: Stack(
          alignment: Alignment.center,
          children: [
            const Icon(Icons.notifications_outlined,
                size: 20, color: AppColors.inkSoft),
            PositionedDirectional(
              top: 9,
              end: 10,
              child: Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                    color: AppColors.camel, shape: BoxShape.circle),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroCard extends StatefulWidget {
  const _HeroCard({required this.data});
  final MockHomeRepository data;

  @override
  State<_HeroCard> createState() => _HeroCardState();
}

class _HeroCardState extends State<_HeroCard> {
  bool _saved = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final ar = l10n.isArabic;
    final data = widget.data;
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
                  PositionedDirectional(
                    top: 12,
                    start: 12,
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
                          Text(data.styleTag(isArabic: ar),
                              style: l10n.style(AppTextStyles.label.copyWith(fontSize: 12))),
                        ],
                      ),
                    ),
                  ),
                  PositionedDirectional(
                    top: 12,
                    end: 12,
                    child: GestureDetector(
                      onTap: () {
                        setState(() => _saved = !_saved);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(_saved
                                ? l10n.tr('Look saved to your favorites.', 'تم حفظ الإطلالة في المفضلة.')
                                : l10n.tr('Removed from favorites.', 'تمت الإزالة من المفضلة.')),
                          ),
                        );
                      },
                      child: CircleAvatar(
                        radius: 16,
                        backgroundColor: _saved ? AppColors.ink : AppColors.white,
                        child: Icon(
                          _saved ? Icons.bookmark : Icons.bookmark_border,
                          size: 16,
                          color: _saved ? AppColors.camelLight : AppColors.inkSoft,
                        ),
                      ),
                    ),
                  ),
                  PositionedDirectional(
                    start: 14,
                    end: 14,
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
                              child: Text(data.pickChip(isArabic: ar),
                                  style: l10n.caps
                                      .copyWith(color: AppColors.bronze, fontSize: 9)),
                            ),
                            const SizedBox(width: 8),
                            const Icon(Icons.calendar_today_outlined,
                                size: 12, color: AppColors.white),
                            const SizedBox(width: 4),
                            Flexible(
                              child: Text(data.pickOccasion(isArabic: ar),
                                  style: l10n.style(AppTextStyles.body.copyWith(
                                      fontSize: 11, color: AppColors.white)),
                                  overflow: TextOverflow.ellipsis),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(data.pickTitle(isArabic: ar),
                            style: l10n.style(AppTextStyles.headlineSerif.copyWith(
                                fontSize: 22, color: AppColors.white))),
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
                    Text(l10n.tr('PALETTE\nMATCH', 'تطابق\nالألوان'),
                        style: l10n.caps.copyWith(height: 1.3)),
                    const SizedBox(width: 14),
                    for (final p in data.palette(isArabic: ar)) ...[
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
                  childAspectRatio: 2.35,
                  children: [
                    for (final piece in data.pieces(isArabic: ar)) _PieceChip(piece: piece),
                  ],
                ),
                const SizedBox(height: 14),
                PillButton(
                  label: l10n.tr('View Outfit Details', 'عرض تفاصيل الإطلالة'),
                  showArrow: true,
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const ClothingDetailsScreen()),
                  ),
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
    final l10n = AppL10n.of(context);
    final dot = switch (label) {
      'Camel' || 'جملي' => AppColors.camel,
      'Charcoal' || 'فحمي' => AppColors.inkSoft,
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
          Text(label, style: l10n.style(AppTextStyles.label.copyWith(fontSize: 11))),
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
    final l10n = AppL10n.of(context);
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
                    style: l10n.style(AppTextStyles.bodyStrong.copyWith(fontSize: 11)),
                    overflow: TextOverflow.ellipsis),
                Text(piece.detail,
                    style: l10n.style(AppTextStyles.body
                        .copyWith(fontSize: 10, color: AppColors.grayText)),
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
      {required this.title, required this.action, this.actionIsCaps = true, this.onActionTap});
  final String title;
  final String action;
  final bool actionIsCaps;
  final VoidCallback? onActionTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Flexible(
          child: Text(title,
              style: l10n.style(AppTextStyles.headlineSerif.copyWith(fontSize: 21)),
              overflow: TextOverflow.ellipsis),
        ),
        const Spacer(),
        GestureDetector(
          onTap: onActionTap,
          child: Text(
            action,
            style: actionIsCaps
                ? l10n.caps
                : l10n.style(AppTextStyles.body
                    .copyWith(fontSize: 12, color: AppColors.grayText)),
          ),
        ),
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
    final l10n = AppL10n.of(context);
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.15,
      children: [
        for (var i = 0; i < tiles.length; i++)
          GestureDetector(
            onTap: () => _onTileTap(context, i),
            child: Container(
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
                      style: l10n.style(AppTextStyles.bodyStrong.copyWith(fontSize: 15))),
                  const SizedBox(height: 2),
                  Text(tiles[i].subtitle,
                      style: l10n.style(AppTextStyles.body
                          .copyWith(fontSize: 11, color: AppColors.grayText)),
                      overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
          ),
      ],
    );
  }

  void _onTileTap(BuildContext context, int index) {
    final Widget dest = switch (index) {
      0 => const MyWardrobeScreen(),
      1 => const ChooseOccasionScreen(),
      2 => const AddNewClothingScreen(), // Add Piece → camera intake
      _ => const MyWardrobeScreen(), // Planner → wardrobe for now
    };
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => dest));
  }
}

class _CuratedRow extends StatelessWidget {
  const _CuratedRow({required this.looks});
  final List<CuratedLook> looks;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    return SizedBox(
      height: 256,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: looks.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, i) {
          final look = looks[i];
          return GestureDetector(
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const ChooseOccasionScreen()),
            ),
            child: Container(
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
                          PositionedDirectional(
                            top: 8,
                            start: 8,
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
                                  Text(
                                    l10n.tr('${look.matchPct}% Match', 'تطابق ${look.matchPct}%'),
                                    style: l10n.style(AppTextStyles.label.copyWith(fontSize: 10)),
                                  ),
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
                            style: l10n.caps.copyWith(fontSize: 9)),
                        const SizedBox(height: 3),
                        Text(look.title,
                            style: l10n.style(AppTextStyles.bodyStrong.copyWith(fontSize: 13)),
                            overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 2),
                        Text(look.detail,
                            style: l10n.style(AppTextStyles.body.copyWith(
                                fontSize: 10, color: AppColors.grayText)),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis),
                      ],
                    ),
                  ),
                ],
              ),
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
    final l10n = AppL10n.of(context);
    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const ClothingDetailsScreen()),
      ),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.creamDeep,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(ensemble.weekday,
                      style: l10n.caps.copyWith(fontSize: 8)),
                  Text(ensemble.day,
                      style: l10n.style(AppTextStyles.bodyStrong.copyWith(fontSize: 16))),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(ensemble.title,
                      style: l10n.style(AppTextStyles.bodyStrong.copyWith(fontSize: 14)),
                      overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 2),
                  Text(ensemble.detail,
                      style: l10n.style(AppTextStyles.body
                          .copyWith(fontSize: 11, color: AppColors.grayText)),
                      overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
            const CircleAvatar(
              radius: 14,
              backgroundColor: AppColors.creamDeep,
              child: Icon(Icons.arrow_forward_ios, size: 12, color: AppColors.inkSoft),
            ),
          ],
        ),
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
    final l10n = AppL10n.of(context);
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
              Text(title, style: l10n.style(AppTextStyles.bodyStrong.copyWith(fontSize: 14))),
            ],
          ),
          const SizedBox(height: 8),
          Text(body,
              style: l10n.style(
                  AppTextStyles.body.copyWith(fontSize: 12, height: 1.45))),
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
    final l10n = AppL10n.of(context);
    final items = [
      (StyliQTab.home, Icons.home_outlined, l10n.tr('HOME', 'الرئيسية')),
      (StyliQTab.wardrobe, Icons.checkroom_outlined, l10n.tr('WARDROBE', 'خزانتي')),
      (StyliQTab.stylist, Icons.auto_awesome, l10n.tr('STYLIST', 'المنسّق')),
      (StyliQTab.saved, Icons.bookmark_border, l10n.tr('SAVED', 'المحفوظات')),
      (StyliQTab.profile, Icons.person_outline, l10n.tr('Profile', 'حسابي')),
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
              Expanded(
                child: GestureDetector(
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
                      Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: l10n.caps.copyWith(
                          fontSize: 9,
                          color: tab == active
                              ? AppColors.ink
                              : AppColors.grayText,
                        ),
                      ),
                    ],
                  ),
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
