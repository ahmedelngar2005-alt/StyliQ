import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/styliq_widgets.dart';

/// Onboarding flow, 3 steps (Figma nodes 30-295, 2-5181, 30-94).
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _page = 0;

  static const _steps = [
    _StepData(
      stepLabel: 'STEP 1 OF 3 • CLOSET SYNC',
      chip: 'CLOSET SYNC',
      heading: 'Your Wardrobe, Digitized',
      body: 'Effortlessly snap or upload your garments. StyliQ\'s AI categorizes colors, fabrics, and silhouettes in seconds.',
      cta: 'Continue',
    ),
    _StepData(
      stepLabel: 'STEP 02 / 03',
      chip: 'STYLIQ ATELIER INTELLIGENCE',
      heading: 'Meet Your AI Personal Stylist',
      body: 'Receive bespoke outfit formulas based on the weather, your calendar events, and your unique aesthetic signature.',
      cta: 'Continue',
    ),
    _StepData(
      stepLabel: 'STEP 3 OF 3',
      chip: 'PERSONAL LOOKBOOK',
      heading: 'Effortless Daily Inspiration',
      body: 'Never wonder what to wear again. Plan weekly capsule looks and discover fresh pairings from clothes you already own.',
      cta: 'Get Started',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final step = _steps[_page];
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 8),
              SizedBox(
                height: 48,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    const Align(alignment: AlignmentDirectional.centerStart, child: StyliQLogo()),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const LanguageToggle(compact: true),
                          const SizedBox(width: 10),
                          GestureDetector(
                            onTap: () => Navigator.of(context).pushReplacementNamed('/auth-welcome'),
                            child: const Text('Skip', style: AppTextStyles.link),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  ...List.generate(3, (i) => Expanded(
                        child: Container(
                          height: 4,
                          margin: EdgeInsetsDirectional.only(end: i < 2 ? 6 : 0),
                          decoration: BoxDecoration(
                            color: i <= _page ? AppColors.ink : AppColors.border,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      )),
                  const SizedBox(width: 14),
                  Text(step.stepLabel, style: AppTextStyles.caps.copyWith(color: AppColors.grayText, fontSize: 10)),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: PageView(
                  controller: _controller,
                  onPageChanged: (i) => setState(() => _page = i),
                  children: const [
                    _WardrobeCollage(),
                    _StylistCollage(),
                    _LookbookCollage(),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Center(child: ChipPill(label: step.chip)),
              const SizedBox(height: 14),
              Text(step.heading, textAlign: TextAlign.center, style: AppTextStyles.displayMedium),
              const SizedBox(height: 10),
              Text(step.body, textAlign: TextAlign.center, style: AppTextStyles.body),
              const SizedBox(height: 18),
              PillButton(
                label: step.cta,
                showArrow: true,
                onPressed: () {
                  if (_page < 2) {
                    _controller.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
                  } else {
                    Navigator.of(context).pushReplacementNamed('/auth-welcome');
                  }
                },
              ),
              const SizedBox(height: 14),
              GestureDetector(
                onTap: () => Navigator.of(context).pushReplacementNamed('/auth-welcome'),
                child: Text(_page == 0 ? 'Skip Setup for Now' : (_page == 2 ? 'Browse Curated Aesthetics ↗' : 'Skip'),
                    style: AppTextStyles.body.copyWith(color: AppColors.grayText)),
              ),
              const SizedBox(height: 18),
            ],
          ),
        ),
      ),
    );
  }
}

class _StepData {
  const _StepData({required this.stepLabel, required this.chip, required this.heading, required this.body, required this.cta});
  final String stepLabel, chip, heading, body, cta;
}

class _FloatChip extends StatelessWidget {
  const _FloatChip({required this.text, this.sub, this.dark = false});
  final String text;
  final String? sub;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: dark ? AppColors.ink : AppColors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2))],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.auto_awesome, size: 11, color: dark ? AppColors.camelLight : AppColors.bronze),
          const SizedBox(width: 5),
          Text(text, style: AppTextStyles.label.copyWith(fontSize: 10, color: dark ? AppColors.white : AppColors.ink)),
          if (sub != null) ...[
            const SizedBox(width: 5),
            Text(sub!, style: AppTextStyles.caps.copyWith(fontSize: 9)),
          ],
        ],
      ),
    );
  }
}

class _WardrobeCollage extends StatelessWidget {
  const _WardrobeCollage();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset('assets/images/onboarding_closet.jpg', fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(color: AppColors.creamDeep)),
                const Positioned(top: 12, left: 12, child: _FloatChip(text: 'AI VISION AUTO-TAG')),
                const Positioned(top: 44, right: 12, child: _FloatChip(text: 'Tailored Blazer', sub: '99% Match')),
                const Positioned(top: 108, left: 14, child: _FloatChip(text: 'Silk Blouse', sub: 'Pure Mulberry')),
                const Positioned(bottom: 44, left: 12, child: _FloatChip(text: 'Minimal Loafers', sub: 'Tuscan Leather')),
                const Positioned(bottom: 14, right: 12, child: _FloatChip(text: '42 Items Parsed', dark: true)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: AppColors.cream, borderRadius: BorderRadius.circular(18)),
          child: const Row(
            children: [
              CircleAvatar(backgroundColor: AppColors.camelLight, child: Icon(Icons.crop_free, size: 18, color: AppColors.bronze)),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Smart Background Cleansing', style: AppTextStyles.bodyStrong),
                    Text('Instant isolation of wardrobe essentials', style: AppTextStyles.body),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StylistCollage extends StatelessWidget {
  const _StylistCollage();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _FloatChip(text: 'Dinner Gala & Gallery Opening'),
            SizedBox(width: 8),
            _FloatChip(text: '98% Match', dark: true),
          ],
        ),
        const SizedBox(height: 12),
        Expanded(
          child: Row(
            children: [
              const Expanded(
                flex: 3,
                child: ArchImage(asset: 'assets/images/onboarding_stylist.jpg', label: 'SILKEN TAILORED ENSEMBLE'),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: Column(
                  children: [
                    const Expanded(child: ArchImage(asset: 'assets/images/onboarding_heels.jpg', label: 'HEELS', circular: true)),
                    const SizedBox(height: 12),
                    const Expanded(child: ArchImage(asset: 'assets/images/onboarding_accents.jpg', label: 'ACCENTS', circular: true)),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(color: AppColors.cream, borderRadius: BorderRadius.circular(18)),
          child: Row(
            children: [
              const Icon(Icons.wb_sunny_outlined, size: 18, color: AppColors.bronze),
              const SizedBox(width: 10),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Calendar & Climate', style: AppTextStyles.bodyStrong),
                    Text('21°C • Mild Breezy Evening', style: AppTextStyles.body),
                  ],
                ),
              ),
              Switch(value: true, onChanged: null, activeTrackColor: AppColors.ink),
            ],
          ),
        ),
      ],
    );
  }
}

class _LookbookCollage extends StatelessWidget {
  const _LookbookCollage();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(
                flex: 3,
                child: ArchImage(asset: 'assets/images/onboarding_parisian.jpg', label: 'PARISIAN CHIC'),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: Column(
                  children: [
                    const ArchImage(asset: 'assets/images/onboarding_monochrome.jpg', label: 'MONOCHROME', circular: true, height: 120),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(color: AppColors.cream, borderRadius: BorderRadius.circular(16)),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('98% WARDROBE FIT', style: AppTextStyles.caps),
                          SizedBox(height: 4),
                          Text('Styled with your existing cashmere cardigan.', style: AppTextStyles.body),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    const ArchImage(asset: 'assets/images/onboarding_loafers.jpg', circular: true, height: 110),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: AppColors.border)),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Warm Tonal Capsule', style: AppTextStyles.body),
                  Text('Fall / Winter', style: AppTextStyles.bodyStrong),
                ],
              ),
              const SizedBox(width: 12),
              ...[
                AppColors.camel,
                AppColors.bronze,
                AppColors.ink,
              ].map((c) => Container(
                    width: 18, height: 18,
                    margin: const EdgeInsetsDirectional.only(start: 4),
                    decoration: BoxDecoration(color: c, shape: BoxShape.circle, border: Border.all(color: AppColors.white, width: 2)),
                  )),
            ],
          ),
        ),
      ],
    );
  }
}
