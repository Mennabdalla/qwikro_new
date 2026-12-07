import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qwikro/l10n/app_strings.dart';
import 'package:qwikro/main.dart';
import 'package:qwikro/state/app_settings.dart';
import 'package:qwikro/theme/app_colors.dart';
import 'package:qwikro/theme/app_theme.dart';
import 'package:qwikro/widgets/app_header.dart';
import 'package:qwikro/widgets/main_shell.dart';

void main() {
  testWidgets('QwikroApp builds and tap-to-skip navigates from splash', (tester) async {
    await tester.pumpWidget(const QwikroApp());
    await tester.pump(const Duration(milliseconds: 500));

    await tester.tapAt(const Offset(100, 100));
    await tester.pumpAndSettle();

    expect(find.text('Sign In'), findsOneWidget);
  });

  testWidgets('MainShell bottom bar renders in RTL and Dark Mode', (tester) async {
    final settings = AppSettings()
      ..setThemeMode(ThemeMode.dark)
      ..setLocale(const Locale('ar'));

    await tester.pumpWidget(
      AppSettingsScope(
        settings: settings,
        child: MaterialApp(
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: settings.themeMode,
          locale: settings.locale,
          supportedLocales: const [Locale('en'), Locale('ar')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: const MainShell(
            location: '/home',
            child: Center(child: Text('Body')),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    const s = AppStrings(true);
    expect(find.text(s.navHome), findsOneWidget);
    expect(find.text(s.navProfile), findsOneWidget);
  });

  testWidgets('AppHeader hides back button on root and shows it on non-root', (tester) async {
    final settings = AppSettings();
    await tester.pumpWidget(
      AppSettingsScope(
        settings: settings,
        child: MaterialApp(
          theme: AppTheme.light,
          home: const Scaffold(
            body: Column(
              children: [
                AppHeader(title: 'Home', showBack: false),
                AppHeader(title: 'Details', showBack: true),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.byIcon(Icons.arrow_back_ios_new_rounded), findsOneWidget);
    expect(AppColors.darkScaffold, const Color(0xFF0A1716));
    expect(AppColors.darkElevated, const Color(0xFF122B28));
  });
}
