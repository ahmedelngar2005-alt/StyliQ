import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:styliq/core/database/app_database.dart';
import 'package:styliq/core/locale/locale_cubit.dart';
import 'package:styliq/core/storage/local_image_storage.dart';
import 'package:styliq/core/theme/app_theme.dart';
import 'package:styliq/core/theme/theme_cubit.dart';
import 'package:styliq/features/ai/data/ai_service.dart';
import 'package:styliq/features/wardrobe/cubit/wardrobe_cubit.dart';
import 'package:styliq/features/wardrobe/data/wardrobe_repository.dart';
import 'package:styliq/features/wardrobe/screens/ai_clothing_analysis_screen.dart';
import 'support/offline_services.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  sqfliteFfiInit();

  testWidgets(
      'AiClothingAnalysisScreen manual entry allows typing into all fields and saving with empty colors',
      (tester) async {
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    final tempDir = Directory.systemTemp.createTempSync('styliq_manual_test_');
    addTearDown(() {
      if (tempDir.existsSync()) {
        tempDir.deleteSync(recursive: true);
      }
    });

    final db = AppDatabase(
      databaseFactory: databaseFactoryFfiNoIsolate,
      overridePath: p.join(tempDir.path, 'manual_test.db'),
    );
    await tester.runAsync(() => db.init());
    addTearDown(() => tester.runAsync(() => db.close()));

    final storage = LocalImageStorage(
      rootDirectoryProvider: () async => tempDir,
    );
    await tester.runAsync(() => storage.init());

    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    final wardrobeCubit = WardrobeCubit(
      WardrobeRepository(database: db, imageStorage: storage),
    );
    await tester.runAsync(() => wardrobeCubit.load());
    addTearDown(wardrobeCubit.close);

    await tester.pumpWidget(
      RepositoryProvider<AiService>.value(
        value: OfflineAiService(),
        child: MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => LocaleCubit(prefs)..setArabic(true)),
            BlocProvider(
              create: (_) =>
                  ThemeCubit(prefs)..setThemeId(StyliQThemeId.minimalBeige),
            ),
            BlocProvider.value(value: wardrobeCubit),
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
                home: const AiClothingAnalysisScreen(manualEntry: true),
              );
            },
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // 1. Tap item name (اسم القطعة), type, and save
    await tester.scrollUntilVisible(
      find.text('اسم القطعة'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('اسم القطعة'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'قميص كتان');
    await tester.tap(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.text('حفظ'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('قميص كتان'), findsOneWidget);

    // 2. Tap category (الفئة) and select
    await tester.tap(find.text('الفئة'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('معاطف'));
    await tester.pumpAndSettle();

    // 3. Tap secondary color (اللون الثانوي), type, save, then clear it back to empty
    await tester.scrollUntilVisible(
      find.text('اللون الثانوي'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('اللون الثانوي'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'أبيض');
    await tester.tap(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.text('حفظ'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('أبيض'), findsOneWidget);

    await tester.tap(find.text('اللون الثانوي'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '');
    await tester.tap(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.text('حفظ'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('أبيض'), findsNothing);

    // 4. Tap pattern (النقشة), type, and save
    await tester.scrollUntilVisible(
      find.text('النقشة'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('النقشة'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'مخطط');
    await tester.tap(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.text('حفظ'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('مخطط'), findsOneWidget);

    // 5. Save to wardrobe with primary and secondary color legitimately empty
    await tester.scrollUntilVisible(
      find.text('حفظ في الخزانة'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('حفظ في الخزانة'));
    await tester.pumpAndSettle();

    expect(wardrobeCubit.state.items.length, 1);
    final saved = wardrobeCubit.state.items.first;
    expect(saved.name, 'قميص كتان');
    expect(saved.categorySlug, 'outerwear');
    expect(saved.colorName, '');
    expect(saved.secondaryColor, '');
    expect(saved.pattern, 'مخطط');

    // 6. Verify primary color (اللون الرئيسي) picker also works without crashing
    await tester.scrollUntilVisible(
      find.text('اللون الرئيسي'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('اللون الرئيسي'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('أسود'));
    await tester.pumpAndSettle();
    expect(find.text('أسود'), findsOneWidget);
  });
}
