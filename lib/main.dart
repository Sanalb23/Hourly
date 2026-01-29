import 'dart:io';

import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:hourly/common/app_border_radius.dart';
import 'package:hourly/common/app_colors.dart';
import 'package:hourly/models/time_entry.dart';
import 'package:path_provider/path_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final dir = Directory(
    '${(await getApplicationDocumentsDirectory()).path}/Hourly/Hive',
  );
  if (!await dir.exists()) await dir.create(recursive: true);

  await Hive.initFlutter(dir.path);
  Hive.registerAdapter(TimeEntryAdapter());

  await Hive.openBox<TimeEntry>("timeEntriesBox");
  await Hive.openBox("userData");

  runApp(const ProviderScope(child: MainApp()));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: FlexThemeData.dark(
        scheme: FlexScheme.blackWhite,
        scaffoldBackground: AppColors.background,
        dialogBackground: AppColors.surface1,
        subThemesData: FlexSubThemesData(
          inputDecoratorRadius: AppBorderRadius.buttonRadiusValue,
          cardRadius: AppBorderRadius.cardRadiusValue,
          dialogRadius: AppBorderRadius.cardRadiusValue,
        ),
      ),

      themeAnimationDuration: const Duration(milliseconds: 200),
      themeAnimationCurve: Curves.easeInOut,

      home: Scaffold(body: null),
    );
  }
}
