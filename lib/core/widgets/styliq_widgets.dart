import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../locale/app_strings.dart';
import '../locale/locale_cubit.dart';

/// The StyliQ hanger monogram + wordmark, as in the Figma header.
class StyliQLogo extends StatelessWidget {
  const StyliQLogo({super.key, this.size = 22, this.showWordmark = true});
  final double size;
  final bool showWordmark;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.dry_cleaning, size: size, color: AppColors.ink),
        if (showWordmark) ...[
          const SizedBox(width: 6),
          Flexible(
            child: Text('STYLIQ',
                style: AppTextStyles.wordmark.copyWith(fontSize: size * 0.9),
                overflow: TextOverflow.ellipsis,
                maxLines: 1),
          ),
        ],
      ],
    );
  }
}

/// Circular monogram emblem used on Splash / Auth Welcome / Guest Mode.
class MonogramEmblem extends StatelessWidget {
  const MonogramEmblem({super.key, this.diameter = 72, this.withSparkle = false});
  final double diameter;
  final bool withSparkle;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: diameter, height: diameter,
          decoration: const BoxDecoration(color: AppColors.cream, shape: BoxShape.circle),
          child: Center(child: Icon(Icons.dry_cleaning, size: diameter * 0.5, color: AppColors.ink)),
        ),
        if (withSparkle)
          Positioned(
            top: -2, right: -2,
            child: Container(
              width: diameter * 0.32, height: diameter * 0.32,
              decoration: const BoxDecoration(color: AppColors.camelLight, shape: BoxShape.circle),
              child: Icon(Icons.auto_awesome, size: diameter * 0.18, color: AppColors.bronze),
            ),
          ),
      ],
    );
  }
}

/// EN / العربية pill from the top bar.
class LanguageToggle extends StatelessWidget {
  const LanguageToggle({super.key, this.compact = false});
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final isArabic = l10n.isArabic;
    return GestureDetector(
      onTap: () => context.read<LocaleCubit>().toggle(),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.cream,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.language, size: 16, color: AppColors.ink),
            const SizedBox(width: 6),
            Text(
              compact ? (isArabic ? 'EN' : 'عر') : (isArabic ? 'EN' : 'العربية'),
              style: l10n.style(AppTextStyles.label.copyWith(fontSize: 12)),
            ),
          ],
        ),
      ),
    );
  }
}

/// Circular back button used across auth screens.
class BackCircle extends StatelessWidget {
  const BackCircle({super.key, this.onTap, this.icon = Icons.arrow_back, this.dark = false});
  final VoidCallback? onTap;
  final IconData icon;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () => Navigator.of(context).maybePop(),
      child: Container(
        width: 42, height: 42,
        decoration: BoxDecoration(
          color: dark ? AppColors.ink : AppColors.cream,
          shape: BoxShape.circle,
          border: Border.all(color: dark ? AppColors.ink : AppColors.border),
        ),
        child: Icon(icon, size: 18, color: dark ? AppColors.white : AppColors.ink),
      ),
    );
  }
}

/// Standard top bar: back circle | centered logo | language toggle.
class StyliQTopBar extends StatelessWidget {
  const StyliQTopBar({super.key, this.showBack = true, this.trailing});
  final bool showBack;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (showBack) Align(alignment: AlignmentDirectional.centerStart, child: BackCircle(onTap: () => Navigator.of(context).maybePop())) ,
          const Center(child: StyliQLogo()),
          Align(alignment: AlignmentDirectional.centerEnd, child: trailing ?? const LanguageToggle()),
        ],
      ),
    );
  }
}

enum PillVariant { black, white, camel, cream }

/// Full-width rounded pill CTA.
class PillButton extends StatelessWidget {
  const PillButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = PillVariant.black,
    this.leading,
    this.showArrow = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final PillVariant variant;
  final Widget? leading;
  final bool showArrow;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final (bg, fg, border) = switch (variant) {
      PillVariant.black => (AppColors.ink, AppColors.white, AppColors.ink),
      PillVariant.white => (AppColors.white, AppColors.ink, AppColors.border),
      PillVariant.camel => (AppColors.camelLight, AppColors.ink, AppColors.camelLight),
      PillVariant.cream => (AppColors.creamDeep, AppColors.ink, AppColors.creamDeep),
    };
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: Material(
        color: bg,
        borderRadius: BorderRadius.circular(32),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(32),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(32),
              border: Border.all(color: border, width: variant == PillVariant.white ? 1.2 : 0),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (leading != null) ...[leading!, const SizedBox(width: 10)],
                Flexible(
                  child: Text(
                    label,
                    style: l10n.style(AppTextStyles.button.copyWith(color: fg)),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (showArrow) ...[
                  const SizedBox(width: 10),
                  Icon(Icons.arrow_forward, size: 18, color: fg),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Small uppercase camel chip, e.g. "ATELIER ACCESS" with sparkle.
class ChipPill extends StatelessWidget {
  const ChipPill({super.key, required this.label, this.icon = Icons.auto_awesome});
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(color: AppColors.camelLight, borderRadius: BorderRadius.circular(20)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: AppColors.bronze),
          const SizedBox(width: 6),
          Flexible(child: Text(label, style: l10n.caps, overflow: TextOverflow.ellipsis, maxLines: 1)),
        ],
      ),
    );
  }
}

/// Rounded label + field pair used across auth forms.
class AtelierField extends StatelessWidget {
  const AtelierField({
    super.key,
    required this.label,
    required this.hint,
    this.icon,
    this.obscure = false,
    this.trailing,
    this.controller,
    this.keyboardType,
  });

  final String label;
  final String hint;
  final IconData? icon;
  final bool obscure;
  final Widget? trailing;
  final TextEditingController? controller;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.label),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: obscure,
          keyboardType: keyboardType,
          style: AppTextStyles.bodyStrong,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTextStyles.body.copyWith(color: AppColors.hint),
            prefixIcon: icon != null ? Icon(icon, size: 19, color: AppColors.grayText) : null,
            suffixIcon: trailing,
            filled: true,
            fillColor: AppColors.white,
            contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 17),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(28),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(28),
              borderSide: const BorderSide(color: AppColors.ink, width: 1.2),
            ),
          ),
        ),
      ],
    );
  }
}

/// Arch-top image card used across onboarding and look previews.
class ArchImage extends StatelessWidget {
  const ArchImage({super.key, required this.asset, this.width, this.height, this.label, this.circular = false, this.labelSize = 9});
  final String asset;
  final double? width;
  final double? height;
  final String? label;
  final bool circular;
  final double labelSize;

  @override
  Widget build(BuildContext context) {
    final containerWidth = width; // may be null or double.infinity → let Container expand
    final h = (height == null || height!.isInfinite) ? 160.0 : height!;
    // For radius calculation, use a finite fallback so we never divide infinity
    final radiusBase = (containerWidth != null && containerWidth.isFinite)
        ? containerWidth
        : 120.0;
    final radius = circular
        ? BorderRadius.circular(radiusBase / 2)
        : BorderRadius.vertical(top: Radius.circular(radiusBase / 2), bottom: const Radius.circular(18));
    return Container(
      width: containerWidth, height: h,
      decoration: BoxDecoration(borderRadius: radius, color: AppColors.creamDeep),
      child: ClipRRect(
        borderRadius: radius,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              asset,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                color: AppColors.creamDeep,
                child: const Center(child: Icon(Icons.checkroom, color: AppColors.camel, size: 30)),
              ),
            ),
            if (label != null)
              Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(top: 14, bottom: 7),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter, end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Colors.black.withValues(alpha: 0.55)],
                    ),
                  ),
                  child: Text(
                    label!,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppL10n.of(context).style(
                      AppTextStyles.caps.copyWith(color: AppColors.white, fontSize: labelSize, letterSpacing: 1.0),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Tappable avatar that navigates to ProfileScreen from any screen.
/// Import lazily to avoid circular deps — uses dynamic import pattern.
class AvatarButton extends StatelessWidget {
  const AvatarButton({super.key, this.radius = 16});
  final double radius;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _goToProfile(context),
      child: CircleAvatar(
        radius: radius,
        backgroundImage: const AssetImage('assets/images/avatar.jpg'),
      ),
    );
  }

  static void _goToProfile(BuildContext context) {
    // We use a dynamic import approach to avoid a hard dependency cycle.
    // ProfileScreen is resolved at runtime via a registered factory.
    final factory = _ProfileScreenFactory.instance;
    if (factory != null) {
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => factory()));
    }
  }
}

/// Simple service-locator so AvatarButton can reach ProfileScreen
/// without styliq_widgets.dart importing from features/.
class _ProfileScreenFactory {
  static Widget Function()? instance;
}

/// Call this once in main() or in ProfileScreen's file to register the factory.
void registerProfileScreenFactory(Widget Function() factory) {
  _ProfileScreenFactory.instance = factory;
}
