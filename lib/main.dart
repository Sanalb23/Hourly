import 'dart:io';
import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:hourly/common/styles/app_colors.dart';
import 'package:hourly/common/styles/app_styles.dart';
import 'package:hourly/enums/entry_filter_type/entry_filter_type.dart';
import 'package:hourly/models/time_entry.dart';
import 'package:hourly/screens/home_screen.dart';
import 'package:path_provider/path_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  final dir = Directory(
    '${(await getApplicationDocumentsDirectory()).path}/Hourly/Hive',
  );
  if (!await dir.exists()) await dir.create(recursive: true);

  await Hive.initFlutter(dir.path);
  Hive.registerAdapter(TimeEntryAdapter());
  Hive.registerAdapter(EntryFilterTypeAdapter());

  await Hive.openBox<TimeEntry>("timeEntriesBox");
  await Hive.openBox("userData");

  Locale deviceLocale = PlatformDispatcher.instance.locale;

  const supportedLocales = [Locale('en'), Locale('es')];

  Locale fallbackLocale =
      supportedLocales.contains(Locale(deviceLocale.languageCode))
      ? Locale(deviceLocale.languageCode)
      : supportedLocales.first;

  runApp(
    EasyLocalization(
      supportedLocales: supportedLocales,
      path: 'lib/assets/translations',
      fallbackLocale: fallbackLocale,
      useOnlyLangCode: true,
      useFallbackTranslations: true,
      child: const ProviderScope(child: MainApp()),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      theme: FlexThemeData.dark(
        scheme: FlexScheme.blackWhite,
        appBarBackground: AppColors.surface2,
        scaffoldBackground: AppColors.background,
        dialogBackground: AppColors.surface1,
        subThemesData: AppStyles.subTheme,
        textTheme: AppStyles.textTheme,
      ),

      themeAnimationDuration: AppStyles.animationsDuration,
      themeAnimationCurve: Curves.easeInOut,

      home: const HomeScreen(),
    );
  }
}
