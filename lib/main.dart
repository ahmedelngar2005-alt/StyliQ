import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/locale/locale_cubit.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_cubit.dart';
import 'core/widgets/styliq_widgets.dart';
import 'features/auth/cubit/auth_cubit.dart';
import 'features/auth/data/mock_auth_repository.dart';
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
import 'features/profile/screens/profile_screen.dart';

void main() {
  registerProfileScreenFactory(() => const ProfileScreen());
  runApp(const StyliQApp());
}

class StyliQApp extends StatelessWidget {
  const StyliQApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => LocaleCubit()),
        BlocProvider(create: (_) => ThemeCubit()),
        BlocProvider(create: (_) => AuthCubit(MockAuthRepository())),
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
  // A stable key means the Navigator is never recreated on theme/locale change.
  final _navKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    final isArabic = context.watch<LocaleCubit>().state;
    final themeIndex = context.watch<ThemeCubit>().state;

    return MaterialApp(
      title: 'StyliQ',
      debugShowCheckedModeBanner: false,
      navigatorKey: _navKey,
      theme: AppTheme.forIndex(themeIndex),
      locale: isArabic ? const Locale('ar') : const Locale('en'),
      supportedLocales: const [Locale('en'), Locale('ar')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      // builder fires for EVERY route — Directionality wraps everything
      // automatically without needing per-screen changes.
      builder: (context, child) => Directionality(
        textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
        child: child!,
      ),
      initialRoute: '/',
      routes: {
        '/':               (_) => const SplashScreen(),
        '/welcome':        (_) => const WelcomeScreen(),
        '/onboarding':     (_) => const OnboardingScreen(),
        '/auth-welcome':   (_) => const AuthWelcomeScreen(),
        '/create-account': (_) => const CreateAccountScreen(),
        '/login':          (_) => const LoginScreen(),
        '/guest':          (_) => const GuestModeScreen(),
        '/verify-email':   (_) => const EmailVerificationScreen(),
        '/forgot-password':(_) => const ForgotPasswordScreen(),
        '/home':           (_) => const HomeScreen(),
      },
    );
  }
}
