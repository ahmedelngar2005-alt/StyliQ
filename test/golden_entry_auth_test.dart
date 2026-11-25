import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:styliq/core/locale/locale_cubit.dart';
import 'package:styliq/features/home/screens/home_screen.dart';
import 'package:styliq/features/wardrobe/screens/clothing_details_screen.dart';
import 'package:styliq/features/wardrobe/screens/my_wardrobe_screen.dart';
import 'package:styliq/features/wardrobe/screens/outerwear_category_screen.dart';
import 'package:styliq/features/wardrobe/screens/add_new_clothing_screen.dart';
import 'package:styliq/features/wardrobe/screens/ai_clothing_analysis_screen.dart';
import 'package:styliq/features/notifications/screens/notifications_screen.dart';
import 'package:styliq/features/profile/screens/profile_screen.dart';
import 'package:styliq/features/profile/screens/my_style_profile_screen.dart';
import 'package:styliq/features/profile/screens/edit_profile_screen.dart';
import 'package:styliq/features/profile/screens/language_selection_screen.dart';
import 'package:styliq/features/wardrobe/screens/network_error_screen.dart';
import 'package:styliq/features/wardrobe/screens/camera_permission_screen.dart';
import 'package:styliq/features/wardrobe/screens/empty_favorites_screen.dart';
import 'package:styliq/features/wardrobe/screens/wardrobe_filter_screen.dart';
import 'package:styliq/features/settings/screens/main_settings_screen.dart';
import 'package:styliq/features/settings/screens/theme_gallery_screen.dart';
import 'package:styliq/features/settings/screens/theme_preview_screen.dart';
import 'package:styliq/features/stylist/screens/ai_stylist_screen.dart';
import 'package:styliq/features/stylist/screens/choose_occasion_screen.dart';
import 'package:styliq/features/stylist/screens/outfit_preferences_screen.dart';
import 'package:styliq/features/stylist/screens/weather_screen.dart';
import 'package:styliq/core/theme/app_theme.dart';
import 'package:styliq/features/auth/cubit/auth_cubit.dart';
import 'package:styliq/features/auth/data/mock_auth_repository.dart';
import 'package:styliq/features/auth/screens/auth_welcome_screen.dart';
import 'package:styliq/features/auth/screens/create_account_screen.dart';
import 'package:styliq/features/auth/screens/email_verification_screen.dart';
import 'package:styliq/features/auth/screens/forgot_password_screen.dart';
import 'package:styliq/features/auth/screens/guest_mode_screen.dart';
import 'package:styliq/features/auth/screens/login_screen.dart';
import 'package:styliq/features/entry/screens/onboarding_screen.dart';
import 'package:styliq/features/entry/screens/splash_screen.dart';
import 'package:styliq/features/entry/screens/welcome_screen.dart';

Widget _wrap(Widget child) {
  return MultiBlocProvider(
    providers: [
      BlocProvider(create: (_) => LocaleCubit()),
      BlocProvider(create: (_) => AuthCubit(MockAuthRepository())),
    ],
    child: MaterialApp(theme: AppTheme.light, debugShowCheckedModeBanner: false, home: child),
  );
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    for (final entry in {
      'PlayfairDisplay': 'assets/fonts/PlayfairDisplay.ttf',
      'PlayfairDisplay-Italic': 'assets/fonts/PlayfairDisplay-Italic.ttf',
      'Manrope': 'assets/fonts/Manrope.ttf',
      'Cairo': 'assets/fonts/Cairo.ttf',
    }.entries) {
      final loader = FontLoader(entry.key)..addFont(rootBundle.load(entry.value));
      await loader.load();
    }
    final icons = FontLoader('MaterialIcons')
      ..addFont(rootBundle.load('/tmp/flutter/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf'));
    await icons.load();
  });
  final screens = <String, Widget>{
    'splash': const SplashScreen(),
    'welcome': const WelcomeScreen(),
    'home': const HomeScreen(),
    'my_wardrobe': const MyWardrobeScreen(),
    'clothing_details': const ClothingDetailsScreen(),
    'outerwear_category': const OuterwearCategoryScreen(),
    'add_new_clothing': const AddNewClothingScreen(),
    'ai_clothing_analysis': const AiClothingAnalysisScreen(),
    'notifications': const NotificationsScreen(),
    'profile': const ProfileScreen(),
    'my_style_profile': const MyStyleProfileScreen(),
    'edit_profile': const EditProfileScreen(),
    'language_selection': const LanguageSelectionScreen(),
    'onboarding': const OnboardingScreen(),
    'auth_welcome': const AuthWelcomeScreen(),
    'create_account': const CreateAccountScreen(),
    'login': const LoginScreen(),
    'guest_mode': const GuestModeScreen(),
    'email_verification': const EmailVerificationScreen(),
    'forgot_password': const ForgotPasswordScreen(),
    'network_error': const NetworkErrorScreen(),
    'camera_permission': const CameraPermissionScreen(),
    'empty_favorites': const EmptyFavoritesScreen(),
    'wardrobe_filter': const WardrobeFilterScreen(),
    'main_settings': const MainSettingsScreen(),
    'theme_gallery': const ThemeGalleryScreen(),
    'theme_preview': const ThemePreviewScreen(),
    'ai_stylist': const AiStylistScreen(),
    'choose_occasion': const ChooseOccasionScreen(),
    'outfit_preferences': const OutfitPreferencesScreen(),
    'weather': const WeatherScreen(),
  };

  for (final entry in screens.entries) {
    testWidgets('golden ${entry.key}', (tester) async {
      tester.view.physicalSize = const Size(780, 1688);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(_wrap(entry.value));
      await tester.runAsync(() async {
        await tester.pumpAndSettle();
        for (final element in tester.allElements) {
          final widget = element.widget;
          if (widget is Image && widget.image is AssetImage) {
            await precacheImage(widget.image, element);
          }
          if (widget is CircleAvatar && widget.backgroundImage is AssetImage) {
            await precacheImage(widget.backgroundImage as AssetImage, element);
          }
        }
      });
      await tester.pumpAndSettle();
      await expectLater(find.byType(entry.value.runtimeType), matchesGoldenFile('goldens/${entry.key}.png'));
    });
  }
}
