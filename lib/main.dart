import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/locale/locale_cubit.dart';
import 'core/theme/app_theme.dart';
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

void main() {
  runApp(const StyliQApp());
}

class StyliQApp extends StatelessWidget {
  const StyliQApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => LocaleCubit()),
        BlocProvider(create: (_) => AuthCubit(MockAuthRepository())),
      ],
      child: BlocBuilder<LocaleCubit, bool>(
        builder: (context, isArabic) {
          return MaterialApp(
            title: 'StyliQ',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            locale: isArabic ? const Locale('ar') : const Locale('en'),
            builder: (context, child) => Directionality(
              textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
              child: child!,
            ),
            initialRoute: '/',
            routes: {
              '/': (_) => const SplashScreen(),
              '/welcome': (_) => const WelcomeScreen(),
              '/onboarding': (_) => const OnboardingScreen(),
              '/auth-welcome': (_) => const AuthWelcomeScreen(),
              '/create-account': (_) => const CreateAccountScreen(),
              '/login': (_) => const LoginScreen(),
              '/guest': (_) => const GuestModeScreen(),
              '/verify-email': (_) => const EmailVerificationScreen(),
              '/forgot-password': (_) => const ForgotPasswordScreen(),
              '/home': (_) => const HomeScreen(),
            },
          );
        },
      ),
    );
  }
}
