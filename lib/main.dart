import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/data/preferences_repository.dart';
import 'core/database/app_database.dart';
import 'core/locale/locale_cubit.dart';
import 'core/storage/local_image_storage.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_cubit.dart';
import 'core/widgets/styliq_widgets.dart';
import 'features/auth/cubit/auth_cubit.dart';
import 'features/auth/data/local_auth_repository.dart';
import 'features/auth/screens/auth_welcome_screen.dart';
import 'features/auth/screens/create_account_screen.dart';
import 'features/auth/screens/email_verification_screen.dart';
import 'features/auth/screens/forgot_password_screen.dart';
import 'features/auth/screens/guest_mode_screen.dart';
import 'features/auth/screens/login_screen.dart';
import 'features/entry/screens/onboarding_screen.dart';
import 'features/entry/screens/splash_screen.dart';
import 'features/entry/screens/welcome_screen.dart';
import 'features/home/screens/home_screen.dart';
import 'features/notifications/cubit/notifications_cubit.dart';
import 'features/notifications/data/notifications_repository.dart';
import 'features/profile/cubit/profile_cubit.dart';
import 'features/profile/data/profile_repository.dart';
import 'features/profile/screens/profile_screen.dart';
import 'features/wardrobe/cubit/wardrobe_cubit.dart';
import 'features/wardrobe/data/wardrobe_repository.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final db = AppDatabase.instance;
  final imageStorage = LocalImageStorage.instance;

  await db.init();
  await imageStorage.init();

  final prefsRepo = PreferencesRepository(
    database: db,
    sharedPreferences: prefs,
  );
  final profileRepo = ProfileRepository(
    database: db,
    imageStorage: imageStorage,
  );
  final wardrobeRepo = WardrobeRepository(
    database: db,
    imageStorage: imageStorage,
  );
  final notificationsRepo = NotificationsRepository(database: db);

  // Restore saved preferences and persisted user data before first frame.
  final savedThemeStr = await prefsRepo.getString(
    PreferencesRepository.keyThemeId,
  );
  final savedIsArabic = await prefsRepo.getBool(
    PreferencesRepository.keyIsArabic,
  );

  final profile = await profileRepo.getProfile();
  final styleProfile = await profileRepo.getStyleProfile(userId: profile.id);
  final categories = await wardrobeRepo.getCategories();
  final items = await wardrobeRepo.getClothingItems();
  final outfits = await wardrobeRepo.getOutfits();
  final stats = await wardrobeRepo.getStats();
  final notifications = await notificationsRepo.getNotifications();

  WardrobeFilterCriteria initialFilter = const WardrobeFilterCriteria();
  final filterRaw = await prefsRepo.getString(
    PreferencesRepository.keyWardrobeFilterJson,
  );
  if (filterRaw != null && filterRaw.isNotEmpty) {
    try {
      final decoded = jsonDecode(filterRaw);
      if (decoded is Map<String, dynamic>) {
        initialFilter = WardrobeFilterCriteria.fromJson(decoded);
      }
    } catch (_) {}
  }

  registerProfileScreenFactory(() => const ProfileScreen());
  runApp(StyliQApp(
    prefs: prefs,
    database: db,
    imageStorage: imageStorage,
    initialTheme: savedThemeStr != null
        ? ThemeCubit.parseThemeId(savedThemeStr)
        : null,
    initialArabic: savedIsArabic,
    initialProfileState: ProfileState(
      status: ProfileStatus.ready,
      profile: profile,
      styleProfile: styleProfile,
    ),
    initialWardrobeState: WardrobeState(
      status: WardrobeStatus.ready,
      categories: categories,
      items: items,
      outfits: outfits,
      stats: stats,
      filterCriteria: initialFilter,
    ),
    initialNotificationsState: NotificationsState(
      status: NotificationsStatus.ready,
      items: notifications,
    ),
  ));
}

class StyliQApp extends StatelessWidget {
  const StyliQApp({
    super.key,
    required this.prefs,
    this.database,
    this.imageStorage,
    this.initialTheme,
    this.initialArabic,
    this.initialProfileState,
    this.initialWardrobeState,
    this.initialNotificationsState,
  });

  final SharedPreferences prefs;
  final AppDatabase? database;
  final LocalImageStorage? imageStorage;
  final StyliQThemeId? initialTheme;
  final bool? initialArabic;
  final ProfileState? initialProfileState;
  final WardrobeState? initialWardrobeState;
  final NotificationsState? initialNotificationsState;

  @override
  Widget build(BuildContext context) {
    final db = database ?? AppDatabase.instance;
    final storage = imageStorage ?? LocalImageStorage.instance;
    final prefsRepo = PreferencesRepository(
      database: db,
      sharedPreferences: prefs,
    );
    final profileRepo = ProfileRepository(
      database: db,
      imageStorage: storage,
    );
    final wardrobeRepo = WardrobeRepository(
      database: db,
      imageStorage: storage,
    );
    final notificationsRepo = NotificationsRepository(database: db);

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => LocaleCubit(
            prefs,
            prefsRepo: prefsRepo,
            initialArabic: initialArabic,
          ),
        ),
        BlocProvider(
          create: (_) => ThemeCubit(
            prefs,
            prefsRepo: prefsRepo,
            initialTheme: initialTheme,
          ),
        ),
        BlocProvider(
          create: (_) => AuthCubit(
            LocalAuthRepository(profileRepository: profileRepo),
          ),
        ),
        BlocProvider(
          create: (_) {
            final cubit = ProfileCubit(
              profileRepo,
              initialState: initialProfileState,
            );
            if (initialProfileState == null) {
              cubit.load();
            }
            return cubit;
          },
        ),
        BlocProvider(
          create: (_) {
            final cubit = WardrobeCubit(
              wardrobeRepo,
              preferencesRepo: prefsRepo,
              initialState: initialWardrobeState,
            );
            if (initialWardrobeState == null) {
              cubit.load();
            }
            return cubit;
          },
        ),
        BlocProvider(
          create: (_) {
            final cubit = NotificationsCubit(
              notificationsRepo,
              initialState: initialNotificationsState,
            );
            if (initialNotificationsState == null) {
              cubit.load();
            }
            return cubit;
          },
        ),
      ],
      child: const _AppView(),
    );
  }
}

class _AppView extends StatefulWidget {
  const _AppView();

  @override
  State<_AppView> createState() => _AppViewState();
}

class _AppViewState extends State<_AppView> {
  // Stable key: Navigator is never recreated on theme/locale change.
  final _navKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    final isArabic = context.watch<LocaleCubit>().state;
    final themeId  = context.watch<ThemeCubit>().state;
    final theme    = AppTheme.build(themeId);

    return MaterialApp(
      title: 'StyliQ',
      debugShowCheckedModeBanner: false,
      navigatorKey: _navKey,
      theme: theme,
      locale: isArabic ? const Locale('ar') : const Locale('en'),
      supportedLocales: const [Locale('en'), Locale('ar')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      // Directionality wraps every route automatically.
      builder: (context, child) => Directionality(
        textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
        child: child!,
      ),
      initialRoute: '/',
      routes: {
        '/':                (_) => const SplashScreen(),
        '/welcome':         (_) => const WelcomeScreen(),
        '/onboarding':      (_) => const OnboardingScreen(),
        '/auth-welcome':    (_) => const AuthWelcomeScreen(),
        '/create-account':  (_) => const CreateAccountScreen(),
        '/login':           (_) => const LoginScreen(),
        '/guest':           (_) => const GuestModeScreen(),
        '/verify-email':    (_) => const EmailVerificationScreen(),
        '/forgot-password': (_) => const ForgotPasswordScreen(),
        '/home':            (_) => const HomeScreen(),
      },
    );
  }
}
