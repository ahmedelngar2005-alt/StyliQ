import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:styliq/core/data/mock_profile.dart';
import 'package:styliq/core/locale/locale_cubit.dart';
import 'package:styliq/core/theme/app_theme.dart';
import 'package:styliq/core/theme/theme_cubit.dart';
import 'package:styliq/features/profile/screens/edit_profile_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
      'EditProfileScreen Update City dialog types, cancels, and saves without controller disposal errors',
      (tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    MockProfile.city = 'Paris, France';
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => LocaleCubit(prefs)..setArabic(false)),
          BlocProvider(
            create: (_) =>
                ThemeCubit(prefs)..setThemeId(StyliQThemeId.minimalBeige),
          ),
        ],
        child: Builder(
          builder: (context) {
            final isArabic = context.watch<LocaleCubit>().state;
            final themeId = context.watch<ThemeCubit>().state;
            return MaterialApp(
              theme: AppTheme.build(themeId),
              locale: isArabic ? const Locale('ar') : const Locale('en'),
              supportedLocales: const [Locale('en'), Locale('ar')],
              localizationsDelegates: const [
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              builder: (context, child) => Directionality(
                textDirection:
                    isArabic ? TextDirection.rtl : TextDirection.ltr,
                child: child!,
              ),
              home: const EditProfileScreen(),
            );
          },
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Paris, France'),
      200,
      scrollable: find.byType(Scrollable).first,
    );

    // Open Update City, edit text, and tap Save
    await tester.tap(find.text('Paris, France'));
    await tester.pumpAndSettle();
    expect(find.text('Update City'), findsOneWidget);

    await tester.enterText(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.byType(TextField),
      ),
      'Cairo, Egypt',
    );
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Cairo, Egypt'), findsOneWidget);

    // Re-open, type, and tap Cancel
    await tester.tap(find.text('Cairo, Egypt'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.byType(TextField),
      ),
      'London',
    );
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Cairo, Egypt'), findsOneWidget);
  });
}
