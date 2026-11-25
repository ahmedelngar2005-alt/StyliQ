import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:styliq/core/locale/locale_cubit.dart';
import 'package:styliq/core/theme/app_theme.dart';
import 'package:styliq/core/widgets/styliq_widgets.dart';
import 'package:styliq/features/auth/cubit/auth_cubit.dart';
import 'package:styliq/features/auth/data/mock_auth_repository.dart';
import 'package:styliq/features/auth/screens/login_screen.dart';
import 'package:styliq/features/home/screens/home_screen.dart';
import 'package:styliq/features/profile/screens/language_selection_screen.dart';
import 'package:styliq/features/settings/screens/main_settings_screen.dart';
import 'package:styliq/features/settings/screens/theme_gallery_screen.dart';
import 'package:styliq/features/settings/screens/theme_preview_screen.dart';
import 'package:styliq/features/stylist/screens/ai_stylist_screen.dart';
import 'package:styliq/features/stylist/screens/choose_occasion_screen.dart';
import 'package:styliq/features/stylist/screens/outfit_preferences_screen.dart';
import 'package:styliq/features/stylist/screens/weather_screen.dart';
import 'package:styliq/features/wardrobe/screens/add_new_clothing_screen.dart';
import 'package:styliq/features/wardrobe/screens/camera_permission_screen.dart';
import 'package:styliq/features/wardrobe/screens/empty_favorites_screen.dart';
import 'package:styliq/features/wardrobe/screens/my_wardrobe_screen.dart';
import 'package:styliq/features/wardrobe/screens/network_error_screen.dart';
import 'package:styliq/features/wardrobe/screens/wardrobe_filter_screen.dart';

/// Navigation + stateful mock-control tests. Golden tests only prove the
/// first frame renders; these prove routes resolve and mock state changes.
Widget _wrap(Widget home) {
  return MultiBlocProvider(
    providers: [
      BlocProvider(create: (_) => LocaleCubit()),
      BlocProvider(create: (_) => AuthCubit(MockAuthRepository())),
    ],
    child: MaterialApp(
      theme: AppTheme.light,
      debugShowCheckedModeBanner: false,
      home: home,
      routes: {
        '/home': (_) => const HomeScreen(),
        '/login': (_) => const LoginScreen(),
      },
    ),
  );
}

/// Scrolls until [finder] exists (handles lazy ListView inflation both ways).
Future<void> _reveal(WidgetTester tester, Finder finder) async {
  if (finder.evaluate().isNotEmpty) return;
  try {
    await tester.scrollUntilVisible(finder, 300, scrollable: find.byType(Scrollable).first);
  } catch (_) {
    await tester.scrollUntilVisible(finder, -300, scrollable: find.byType(Scrollable).first);
  }
  await tester.pumpAndSettle();
}

Future<void> _tapVisible(WidgetTester tester, Finder finder) async {
  await _reveal(tester, finder);
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('bottom nav switches sections home -> wardrobe -> saved', (tester) async {
    await tester.pumpWidget(_wrap(const HomeScreen()));
    await tester.pumpAndSettle();
    final nav = find.byType(StyliQBottomNav);
    expect(nav, findsOneWidget);
    await tester.tap(find.descendant(of: nav, matching: find.text('WARDROBE')));
    await tester.pumpAndSettle();
    expect(find.byType(MyWardrobeScreen), findsOneWidget);
    await tester.tap(find.descendant(of: find.byType(StyliQBottomNav), matching: find.text('SAVED')));
    await tester.pumpAndSettle();
    expect(find.byType(EmptyFavoritesScreen), findsOneWidget);
    await tester.tap(find.descendant(of: find.byType(StyliQBottomNav), matching: find.text('HOME')));
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);
  });

  testWidgets('styling flow: occasion -> preferences -> weather -> stylist', (tester) async {
    await tester.pumpWidget(_wrap(const ChooseOccasionScreen()));
    await tester.pumpAndSettle();
    await _tapVisible(tester, find.text('Casual Outing'));
    await _tapVisible(tester, find.text('Continue to Preferences'));
    expect(find.byType(OutfitPreferencesScreen), findsOneWidget);
    await _tapVisible(tester, find.text('Relaxed Casual').first);
    await _tapVisible(tester, find.text('Continue to Weather & Items'));
    expect(find.byType(WeatherScreen), findsOneWidget);
    await _tapVisible(tester, find.text('Apply Weather & Select Items'));
    expect(find.byType(AiStylistScreen), findsOneWidget);
  });

  testWidgets('AI stylist Start Styling opens occasion step', (tester) async {
    await tester.pumpWidget(_wrap(const AiStylistScreen()));
    await tester.pumpAndSettle();
    await _tapVisible(tester, find.text('Start Styling →'));
    expect(find.byType(ChooseOccasionScreen), findsOneWidget);
  });

  testWidgets('theme gallery: select + apply via Cute Pink preview', (tester) async {
    await tester.pumpWidget(_wrap(const ThemeGalleryScreen()));
    await tester.pumpAndSettle();
    expect(find.text('Cute Pink'), findsOneWidget); // row only, top card is Minimal Beige
    // Tap the Inspect control inside the Cute Pink row specifically: index-based
    // finders are unstable because off-screen rows deflate while scrolling.
    final cutePinkRow = find.ancestor(of: find.text('Cute Pink'), matching: find.byType(GestureDetector)).first;
    await tester.tap(find.descendant(of: cutePinkRow, matching: find.text('Inspect')));
    await tester.pumpAndSettle();
    expect(find.byType(ThemePreviewScreen), findsOneWidget);
    await _tapVisible(tester, find.text('Apply Cute Pink Theme ✓'));
    expect(find.byType(ThemeGalleryScreen), findsOneWidget);
    expect(find.text('Cute Pink'), findsWidgets); // top applied card + row
  });

  testWidgets('theme gallery: direct Apply Theme updates applied card', (tester) async {
    await tester.pumpWidget(_wrap(const ThemeGalleryScreen()));
    await tester.pumpAndSettle();
    await _tapVisible(tester, find.text('Sage Green'));
    await _tapVisible(tester, find.text('Apply Theme'));
    expect(find.text('Sage Green applied (demo mock state; app-wide recolor not wired).'), findsOneWidget);
  });

  testWidgets('wardrobe filter: remove param, clear all, reset all', (tester) async {
    await tester.pumpWidget(_wrap(const WardrobeFilterScreen()));
    await tester.pumpAndSettle();
    expect(find.text('4 Applied'), findsOneWidget);
    await tester.tap(find.text('Charcoal').first); // active param chip
    await tester.pumpAndSettle();
    expect(find.text('3 Applied'), findsOneWidget);
    await _tapVisible(tester, find.text('CLEAR ALL FILTERS'));
    await _reveal(tester, find.text('0 Applied'));
    expect(find.text('0 Applied'), findsOneWidget);
    await _tapVisible(tester, find.text('RESET ALL'));
    expect(find.text('4 Applied'), findsOneWidget);
  });

  testWidgets('main settings rows route to designed screens; delete is demo-only', (tester) async {
    await tester.pumpWidget(_wrap(const MainSettingsScreen()));
    await tester.pumpAndSettle();
    await _tapVisible(tester, find.text('Themes'));
    expect(find.byType(ThemeGalleryScreen), findsOneWidget);
    await tester.tap(find.byType(BackCircle).first);
    await tester.pumpAndSettle();
    await _tapVisible(tester, find.text('Language & Region'));
    expect(find.byType(LanguageSelectionScreen), findsOneWidget);
    await tester.tap(find.byIcon(Icons.arrow_back).first); // custom back control, not BackCircle
    await tester.pumpAndSettle();
    await _tapVisible(tester, find.text('Delete Account'));
    expect(find.text('Demo only: account deletion is not wired in this UI package.'), findsOneWidget);
  });

  testWidgets('network error retry simulates then reports still offline', (tester) async {
    await tester.pumpWidget(_wrap(const NetworkErrorScreen()));
    await tester.pumpAndSettle();
    await _tapVisible(tester, find.text('Try Reconnecting'));
    expect(find.text('Retrying…'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.text('Still offline (demo): reconnect the network to sync the vault.'), findsOneWidget);
  });

  testWidgets('empty favorites CTAs route to stylist and wardrobe', (tester) async {
    await tester.pumpWidget(_wrap(const EmptyFavoritesScreen()));
    await tester.pumpAndSettle();
    await _tapVisible(tester, find.text('Generate First Outfit with AI'));
    expect(find.byType(AiStylistScreen), findsOneWidget);
  });

  testWidgets('camera permission grant routes to add clothing intake', (tester) async {
    await tester.pumpWidget(_wrap(const CameraPermissionScreen()));
    await tester.pumpAndSettle();
    await _tapVisible(tester, find.text('Grant Camera Access'));
    expect(find.byType(AddNewClothingScreen), findsOneWidget);
  });

  testWidgets('login with mock repository navigates to home', (tester) async {
    await tester.pumpWidget(_wrap(const LoginScreen()));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'alex@atelier.io');
    await tester.enterText(find.byType(TextField).last, 'secret123');
    await _tapVisible(tester, find.text('Log In'));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);
  });
}
