import 'package:flutter/material.dart';
import 'package:styliq/core/locale/app_strings.dart';
import 'package:styliq/core/theme/app_text_styles.dart';
import 'package:styliq/core/theme/styliq_colors.dart';
import 'package:styliq/core/widgets/styliq_widgets.dart';
import 'package:styliq/features/home/screens/home_screen.dart';
import 'package:styliq/features/profile/cubit/profile_cubit.dart';
import 'package:styliq/features/profile/mood_labels.dart';
import 'package:styliq/features/stylist/screens/choose_occasion_screen.dart';
import 'package:styliq/features/wardrobe/cubit/wardrobe_cubit.dart';
import 'package:styliq/features/wardrobe/models/clothing_item.dart';
import 'package:styliq/features/wardrobe/models/outfit_model.dart';
import 'package:styliq/features/wardrobe/screens/clothing_details_screen.dart';
import 'package:styliq/features/weather/cubit/weather_cubit.dart';
import 'package:styliq/features/weather/weather_text.dart';

class AiStylistScreen extends StatelessWidget {
  const AiStylistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c    = StyliQColors.of(context);
    final profile = maybeWatchCubit<ProfileCubit>(context)?.state.profile;
    final styleProfile =
        maybeWatchCubit<ProfileCubit>(context)?.state.styleProfile;
    final wardrobeState = maybeWatchCubit<WardrobeCubit>(context)?.state;
    final firstName =
        profile?.firstName ?? l10n.tr('Alex', 'أليكس');
    final totalItems = wardrobeState?.stats.totalItems ?? 148;
    final occasion = styleProfile?.selectedOccasion ?? 'Casual Elegance';
    final mood = styleProfile?.mood ?? 'Confident';
    final weatherState = maybeWatchCubit<WeatherCubit>(context)?.state ??
        const WeatherState();
    final weather = weatherState.snapshot;
    return Scaffold(
      backgroundColor: c.background,
      bottomNavigationBar: const StyliQBottomNav(active: StyliQTab.stylist),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          children: [
            Row(children: [
              const _LogoMark(),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'StyliQ',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.bodyStrong
                            .copyWith(color: c.textPrimary),
                      ),
                      Text(
                        l10n.tr('ATELIER DIGITAL', 'الأتيليه الرقمي'),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: l10n.style(TextStyle(
                          fontFamily: AppTextStyles.sans,
                          fontSize: 8,
                          letterSpacing: 2,
                          color: c.textSecondary,
                        )),
                      ),
                    ]),
              ),
              const SizedBox(width: 8),
              const LanguageToggle(compact: true),
              const SizedBox(width: 8),
              const AvatarButton(radius: 16),
            ]),
            const SizedBox(height: 18),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ChipPill(
                    label: l10n.tr('ATELIER AI STYLIST', 'منسّق الأتيليه الذكي'),
                  ),
                  ChipPill(
                    label: l10n.tr(
                      'MOOD • ${moodLabel(l10n, mood)}',
                      'المزاج • ${moodLabel(l10n, mood)}',
                    ),
                    icon: Icons.auto_awesome,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              l10n.tr('Good morning, $firstName', 'صباح الخير، $firstName'),
              style: l10n.style(
                  AppTextStyles.displayMedium.copyWith(color: c.textPrimary)),
            ),
            const SizedBox(height: 6),
            RichText(
              text: TextSpan(
                style: l10n
                    .style(AppTextStyles.body.copyWith(color: c.textSecondary)),
                children: [
                  TextSpan(
                      text: l10n.tr('Your curated wardrobe has ',
                          'تضم خزانتك المختارة ')),
                  TextSpan(
                    text: l10n.tr('$totalItems items', '$totalItems قطعة'),
                    style: l10n.style(AppTextStyles.bodyStrong
                        .copyWith(color: c.textPrimary)),
                  ),
                  TextSpan(
                      text: l10n.tr(
                          ' cataloged & ready for algorithmic synergy.',
                          ' مفهرسة وجاهزة للتنسيق الذكي.')),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: c.card,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: c.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: c.chipBg,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.wb_sunny_outlined,
                          size: 18, color: c.accentStrong),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            weather == null
                                ? weatherSummaryLine(l10n, weatherState)
                                : l10n.tr(
                                    '${weather.placeName}, ${weather.temperatureRound}°C',
                                    '${weather.placeName}، ${weather.temperatureRound}°م',
                                  ),
                            style: l10n.style(AppTextStyles.bodyStrong
                                .copyWith(color: c.textPrimary)),
                          ),
                          Text(
                            weather == null
                                ? l10n.tr('Live readings pending',
                                    'في انتظار بيانات الطقس')
                                : l10n.tr(
                                    '${weatherConditionLabel(l10n, weather.weatherCode, isDay: weather.isDay)} • Humidity ${weather.humidityPercent}%',
                                    '${weatherConditionLabel(l10n, weather.weatherCode, isDay: weather.isDay)} • الرطوبة ${weather.humidityPercent}٪',
                                  ),
                            style: l10n.style(AppTextStyles.body.copyWith(
                                fontSize: 11, color: c.textSecondary)),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: c.surface,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        l10n.tr('Autumn\nCore', 'جوهر\nالخريف'),
                        textAlign: TextAlign.center,
                        style: l10n.caps
                            .copyWith(fontSize: 8, color: c.accentStrong),
                      ),
                    ),
                  ]),
                  Divider(height: 22, color: c.border),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.auto_awesome,
                          size: 14, color: c.accentStrong),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          l10n.tr(
                            'Recommended: Lightweight virgin wool coats, mulberry silk foundations & breathable pleated drapery.',
                            'الموصى به: معاطف صوف خفيفة، أساسيات حرير التوت وبناطيل بكسرات مريحة.',
                          ),
                          style: l10n.style(AppTextStyles.body.copyWith(
                              fontSize: 12, color: c.textSecondary)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: c.deepSurface,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: c.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Flexible(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 9, vertical: 5),
                        decoration: BoxDecoration(
                          color: c.card.withValues(alpha: 0.72),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          l10n.tr('● 100% WARDROBE SYNCED',
                              '● الخزانة متزامنة ١٠٠٪'),
                          overflow: TextOverflow.ellipsis,
                          style: l10n.caps
                              .copyWith(fontSize: 8, color: c.accentStrong),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        l10n.tr('Formula Engine v3.4', 'محرك التنسيق v3.4'),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: l10n.style(AppTextStyles.body
                            .copyWith(fontSize: 10, color: c.textSecondary)),
                      ),
                    ),
                  ]),
                  const SizedBox(height: 12),
                  Text(
                    l10n.tr("Synthesize Today's Silhouette",
                        'ابتكر إطلالة اليوم'),
                    style: l10n.style(AppTextStyles.headlineSerif
                        .copyWith(color: c.textPrimary)),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.tr(
                      'Let the atelier orchestrate dynamic textures, chromatic balance, and micro-climate warmth.',
                      'دع الأتيليه ينسّق الخامات المتناغمة والتوازن اللوني والدفء الملائم للطقس.',
                    ),
                    style: l10n.style(AppTextStyles.body
                        .copyWith(fontSize: 12, color: c.textSecondary)),
                  ),
                  const SizedBox(height: 14),
                  Row(children: [
                    Expanded(
                      child: SizedBox(
                        height: 50,
                        child: Material(
                          color: c.accentStrong,
                          borderRadius: BorderRadius.circular(28),
                          child: InkWell(
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute(
                                  builder: (_) => const ChooseOccasionScreen()),
                            ),
                            borderRadius: BorderRadius.circular(28),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.auto_awesome,
                                    size: 16, color: c.onAccent),
                                const SizedBox(width: 8),
                                Flexible(
                                  child: Text(
                                    l10n.tr('Start Styling →', 'ابدأ التنسيق ←'),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: l10n.style(AppTextStyles.button
                                        .copyWith(
                                            color: c.onAccent, fontSize: 14)),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                            builder: (_) => const ChooseOccasionScreen()),
                      ),
                      child: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: c.card,
                          shape: BoxShape.circle,
                          border: Border.all(color: c.border),
                        ),
                        child: Icon(Icons.tune, size: 20, color: c.textPrimary),
                      ),
                    ),
                  ]),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      Icon(Icons.auto_awesome,
                          size: 11, color: c.accentStrong),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          l10n.tr('ATELIER MASTERPIECE', 'تحفة الأتيليه'),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: l10n.caps
                              .copyWith(fontSize: 9, color: c.accentStrong),
                        ),
                      ),
                    ]),
                    const SizedBox(height: 4),
                    Text(
                      l10n.tr('Curated Suggestion of the Day',
                          'اقتراح اليوم المختار'),
                      style: l10n.style(AppTextStyles.headlineSerif
                          .copyWith(color: c.textPrimary)),
                    ),
                  ],
                ),
              ),
              Icon(Icons.format_quote, size: 22, color: c.accent),
            ]),
            const SizedBox(height: 12),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(
                flex: 3,
                child: Stack(children: [
                  const ArchImage(
                    asset: 'assets/images/wardrobe_coat.jpg',
                    height: 210,
                    circular: true,
                  ),
                  PositionedDirectional(
                    top: 10,
                    start: 10,
                    end: 10,
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: _PhotoPill(
                          l10n.tr('98% Wardrobe Harmony', 'توافق ٩٨٪ مع الخزانة')),
                    ),
                  ),
                  PositionedDirectional(
                    bottom: 10,
                    start: 10,
                    end: 10,
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child:
                          _PhotoPill(l10n.tr('Cashmere Overcoat', 'معطف كشمير')),
                    ),
                  ),
                ]),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 2,
                child: Column(children: [
                  ArchImage(
                    asset: 'assets/images/wardrobe_blouse.jpg',
                    height: 100,
                    label: l10n.tr('WHITE TEE', 'تيشيرت أبيض'),
                    circular: true,
                  ),
                  const SizedBox(height: 10),
                  ArchImage(
                    asset: 'assets/images/wardrobe_pants.jpg',
                    height: 100,
                    label: l10n.tr('WOOL TROUSERS', 'بنطال صوف'),
                    circular: true,
                  ),
                ]),
              ),
            ]),
            const SizedBox(height: 12),
            Text(
              l10n.tr('SIGNATURE LOOK #08 • Casual Elegance',
                  'إطلالة مميزة #٠٨ • أناقة كاجوال'),
              style: l10n.caps.copyWith(fontSize: 9, color: c.accentStrong),
            ),
            const SizedBox(height: 6),
            Text(
              l10n.tr(
                'The structural drape of heavy camel cashmere elevates crisp ivory silk against deep charcoal wool.',
                'الانسدال الهيكلي للكشمير الجملي الفاخر يبرز نعومة الحرير العاجي مع الصوف الفحمي العميق.',
              ),
              style:
                  l10n.style(AppTextStyles.body.copyWith(color: c.textSecondary)),
            ),
            const SizedBox(height: 12),
            Wrap(spacing: 8, runSpacing: 8, children: [
              _SlotChip(l10n.tr('OUTER', 'الطبقة الخارجية'), 'Max Mara'),
              _SlotChip(l10n.tr('TOP', 'القطعة العلوية'), 'Totême'),
              _SlotChip(l10n.tr('BOTTOM', 'القطعة السفلية'), 'The Row'),
              _SlotChip(l10n.tr('BAG', 'الحقيبة'), 'Bottega'),
            ]),
            const SizedBox(height: 14),
            Row(children: [
              Expanded(
                child: SizedBox(
                  height: 50,
                  child: Material(
                    color: c.accentStrong,
                    borderRadius: BorderRadius.circular(28),
                    child: InkWell(
                      onTap: () {
                        final slots = _lookSlots(wardrobeState);
                        if (slots.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(l10n.tr(
                                'This look has no pieces from your wardrobe yet.',
                                'هذه الإطلالة ليس لها قطع من خزانتك بعد.',
                              )),
                            ),
                          );
                          return;
                        }
                        // The look's own piece, so details never open a
                        // different garment.
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => ClothingDetailsScreen(
                              itemId: slots.first.clothingItemId,
                            ),
                          ),
                        );
                      },
                      borderRadius: BorderRadius.circular(28),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Flexible(
                            child: Text(
                              l10n.tr('View Outfit Details',
                                  'عرض تفاصيل الإطلالة'),
                              style: l10n.style(AppTextStyles.button
                                  .copyWith(color: c.onAccent)),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Icon(Icons.arrow_forward,
                              size: 16, color: c.onAccent),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              GestureDetector(
                onTap: () async {
                  final cubit = maybeReadCubit<WardrobeCubit>(context);
                  if (cubit == null) {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (_) => const ChooseOccasionScreen()),
                    );
                    return;
                  }
                  // The look is saved with the pieces it is made of, so
                  // outfit_items is written with the outfit.
                  final slots = _lookSlots(cubit.state);
                  if (slots.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(l10n.tr(
                          'Add pieces to your wardrobe before saving a look.',
                          'أضف قطعاً إلى خزانتك قبل حفظ الإطلالة.',
                        )),
                      ),
                    );
                    return;
                  }
                  final saved = await cubit.createAndSaveOutfit(
                    title: 'Cashmere Overcoat & Silk Edit',
                    titleAr: 'معطف كشمير وتنسيق حريري',
                    subtitle: occasion,
                    subtitleAr: occasion,
                    occasion: occasion,
                    styleTag: occasion.toUpperCase(),
                    palette: const ['Camel', 'Ivory', 'Charcoal'],
                    matchPct: 98,
                    coverImagePath: 'assets/images/wardrobe_coat.jpg',
                    items: slots,
                  );
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(saved == null
                          ? l10n.tr(
                              'Could not save the look. Try again.',
                              'تعذّر حفظ الإطلالة. حاول مرة أخرى.',
                            )
                          : l10n.tr(
                              'Outfit saved to your lookbook.',
                              'تم حفظ الإطلالة في المحفوظات.',
                            )),
                    ),
                  );
                },
                child: Container(
                  height: 50,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: c.card,
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: c.border),
                  ),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(Icons.bookmark_add_outlined,
                        size: 16, color: c.textPrimary),
                    const SizedBox(width: 5),
                    Text(
                      l10n.tr('Save Look', 'حفظ الإطلالة'),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: l10n.style(AppTextStyles.label
                          .copyWith(fontSize: 11.5, color: c.textPrimary)),
                    ),
                  ]),
                ),
              ),
            ]),
            const SizedBox(height: 20),
            Row(children: [
              Expanded(
                child: Text(
                  l10n.tr('Styling Occasion', 'مناسبة التنسيق'),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: l10n.style(
                      AppTextStyles.headlineSerif.copyWith(color: c.textPrimary)),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                l10n.tr('5 Presets', '٥ قوالب'),
                style:
                    l10n.caps.copyWith(fontSize: 9, color: c.textSecondary),
              ),
            ]),
            const SizedBox(height: 10),
            SizedBox(
              height: 42,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (_) => const ChooseOccasionScreen()),
                    ),
                    child: _OccChip(Icons.work_outline,
                        l10n.tr('Work & Office', 'العمل والمكتب'), true),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (_) => const ChooseOccasionScreen()),
                    ),
                    child: _OccChip(Icons.nightlife_outlined,
                        l10n.tr('Dinner Gala', 'حفل عشاء'), false),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (_) => const ChooseOccasionScreen()),
                    ),
                    child: _OccChip(Icons.local_cafe_outlined,
                        l10n.tr('Casual Chic', 'كاجوال أنيق'), false),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (_) => const ChooseOccasionScreen()),
                    ),
                    child: _OccChip(Icons.terrain_outlined,
                        l10n.tr('Weekend Escape', 'عطلة نهاية الأسبوع'), false),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (_) => const ChooseOccasionScreen()),
                    ),
                    child: _OccChip(Icons.museum_outlined,
                        l10n.tr('Gallery Evening', 'أمسية معرض'), false),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(children: [
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.tr('Recently Generated', 'المُنشأة مؤخراً'),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: l10n.style(AppTextStyles.headlineSerif
                            .copyWith(color: c.textPrimary)),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.tr('Archived algorithmic combinations',
                            'تنسيقات ذكية مؤرشفة'),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: l10n.style(TextStyle(
                          fontFamily: AppTextStyles.sans,
                          fontSize: 11,
                          color: c.textSecondary,
                        )),
                      ),
                    ]),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                      builder: (_) => const ChooseOccasionScreen()),
                ),
                child: Text(
                  l10n.tr('See All ›', 'عرض الكل ‹'),
                  style: l10n.style(AppTextStyles.label
                      .copyWith(fontSize: 12, color: c.accentStrong)),
                ),
              ),
            ]),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(
                child: _GeneratedCard(
                  asset: 'assets/images/guest_drapes.jpg',
                  pill: l10n.tr('Worn 2d ago', 'ارتُديت منذ يومين'),
                  caps: l10n.tr('FORMAL FOCUS', 'طابع رسمي'),
                  title: l10n.tr('Executive Tweed…', 'بدلة تويد تنفيذية…'),
                  meta: l10n.tr('3 Pieces', '٣ قطع'),
                  fit: l10n.tr('94% Fit', 'تطابق ٩٤٪'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _GeneratedCard(
                  asset: 'assets/images/onboarding_stylist.jpg',
                  pill: l10n.tr('Generated', 'مُنشأة'),
                  caps: l10n.tr('RELAXED LUXE', 'فخامة مريحة'),
                  title: l10n.tr('Autumn Silk & Knit…', 'حرير وتريكو الخريف…'),
                  meta: l10n.tr('4 Pieces', '٤ قطع'),
                  fit: l10n.tr('96% Fit', 'تطابق ٩٦٪'),
                ),
              ),
            ]),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: c.surface,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: c.chipBg,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.psychology_outlined,
                        size: 18, color: c.accentStrong),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.tr('Stylist Reflection', 'رؤية المنسّق'),
                          style: l10n.style(AppTextStyles.bodyStrong
                              .copyWith(color: c.textPrimary)),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l10n.tr(
                            "Alex, you have worn monochrome dark bases for 4 consecutive days. Today's formula introduces champagne silk and camel cashmere to bring warmth to Paris's overcast horizon.",
                            'أليكس، لقد ارتديت ألواناً داكنة أحادية لـ ٤ أيام متتالية. تنسيق اليوم يضيف حرير الشامبين وكشمير الجملي لمنحك دفئاً وأناقة في أجواء باريس الغائمة.',
                          ),
                          style: l10n.style(AppTextStyles.body.copyWith(
                              fontSize: 12, color: c.textSecondary)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LogoMark extends StatelessWidget {
  const _LogoMark();
  @override
  Widget build(BuildContext context) {
    final c = StyliQColors.of(context);
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(color: c.accentStrong, shape: BoxShape.circle),
      child: Icon(Icons.auto_awesome, size: 18, color: c.onAccent),
    );
  }
}

class _PhotoPill extends StatelessWidget {
  const _PhotoPill(this.label);
  final String label;
  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c    = StyliQColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: c.card.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: l10n.caps.copyWith(fontSize: 8, color: c.textPrimary),
      ),
    );
  }
}

class _SlotChip extends StatelessWidget {
  const _SlotChip(this.slot, this.brand);
  final String slot;
  final String brand;
  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c    = StyliQColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: c.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: c.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            slot,
            style: l10n.caps.copyWith(fontSize: 8, color: c.textSecondary),
          ),
          const SizedBox(height: 2),
          Text(
            brand,
            style: AppTextStyles.label
                .copyWith(fontSize: 12, color: c.textPrimary),
          ),
        ],
      ),
    );
  }
}

class _OccChip extends StatelessWidget {
  const _OccChip(this.icon, this.label, this.selected);
  final IconData icon;
  final String label;
  final bool selected;
  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c    = StyliQColors.of(context);
    return Container(
      margin: const EdgeInsetsDirectional.only(end: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: selected ? c.accentStrong : c.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: selected ? c.accentStrong : c.border),
      ),
      child: Row(children: [
        Icon(icon, size: 14, color: selected ? c.onAccent : c.accentStrong),
        const SizedBox(width: 6),
        Text(
          label,
          style: l10n.style(AppTextStyles.label.copyWith(
            fontSize: 12,
            color: selected ? c.onAccent : c.textPrimary,
          )),
        ),
      ]),
    );
  }
}

class _GeneratedCard extends StatelessWidget {
  const _GeneratedCard({
    required this.asset,
    required this.pill,
    required this.caps,
    required this.title,
    required this.meta,
    required this.fit,
  });
  final String asset;
  final String pill;
  final String caps;
  final String title;
  final String meta;
  final String fit;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c    = StyliQColors.of(context);
    return Container(
      decoration: BoxDecoration(
        color: c.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: c.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(children: [
            ArchImage(asset: asset, height: 150, circular: true),
            PositionedDirectional(
              top: 8,
              start: 8,
              child: _PhotoPill(pill),
            ),
          ]),
          Padding(
            padding: const EdgeInsets.all(11),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  caps,
                  style: l10n.caps
                      .copyWith(fontSize: 8, color: c.accentStrong),
                ),
                const SizedBox(height: 3),
                Text(
                  title,
                  style: l10n.style(AppTextStyles.bodyStrong
                      .copyWith(fontSize: 13, color: c.textPrimary)),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 5),
                Row(children: [
                  Flexible(
                    child: Text(
                      meta,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: l10n.style(AppTextStyles.body
                          .copyWith(fontSize: 11, color: c.textSecondary)),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: Text(
                        fit,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: l10n.style(AppTextStyles.label
                            .copyWith(fontSize: 11, color: c.accentStrong)),
                      ),
                    ),
                  ),
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The pieces this screen's look is made of, resolved to real wardrobe items:
/// one per slot, in the order the slots appear on screen.
List<OutfitItemSlot> _lookSlots(WardrobeState? state) {
  if (state == null) return const [];
  const slotsByCategory = [
    ('OUTER', 'outerwear'),
    ('TOP', 'tops'),
    ('BOTTOM', 'bottoms'),
    ('BAG', 'bags'),
  ];
  final slots = <OutfitItemSlot>[];
  var order = 1;
  for (final (label, slug) in slotsByCategory) {
    ClothingItem? match;
    for (final item in state.items) {
      if (item.categorySlug == slug && item.id != null) {
        match = item;
        break;
      }
    }
    if (match == null) continue;
    slots.add(OutfitItemSlot(
      clothingItemId: match.id!,
      slotLabel: label,
      sortOrder: order++,
      item: match,
    ));
  }
  return slots;
}
