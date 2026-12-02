import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:hourly/common/app_icons/small_icon.dart';
import 'package:hourly/common/styles/app_border_radius.dart';
import 'package:hourly/common/styles/app_colors.dart';
import 'package:hourly/common/styles/app_spacing.dart';
import 'package:hourly/common/styles/app_styles.dart';
import 'package:hourly/common/extensions/theme_extensions.dart';
import 'package:hourly/widgets/sections/hourly_rate_section.dart';
import 'package:hourly/widgets/sections/entries_section/entries_section.dart';
import 'package:hourly/widgets/sections/stats_section/stats_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.surface2,
        title: Row(
          children: [
            const Image(
              image: AssetImage("lib/assets/icon/icon_foreground.png"),
              height: 58,
            ),

            Text("Hourly", style: context.tt.displayMedium),
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: AppSpacing.mSpacing),
            child: _LocaleToggleButton(),
          ),
        ],
      ),

      body: Padding(
        padding: AppStyles.xlPadding,
        child: Column(
          spacing: AppSpacing.xlSpacing,
          children: [
            HourlyRateSection(),
            StatsSection(),
            Expanded(child: EntriesSection()),
          ],
        ),
      ),
    );
  }
}

class _LocaleToggleButton extends StatelessWidget {
  const _LocaleToggleButton();

  @override
  Widget build(BuildContext context) {
    final isEnglish = context.locale.languageCode == 'en';

    return Tooltip(
      message: context.tr('common.change_language'),
      child: TextButton(
        onPressed: () {
          context.setLocale(isEnglish ? const Locale('es') : const Locale('en'));
        },
        style: TextButton.styleFrom(
          backgroundColor: AppColors.surface1,
          shape: RoundedRectangleBorder(
            borderRadius: AppBorderRadius.buttonRadius,
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.mSpacing,
            vertical: AppSpacing.sSpacing,
          ),
        ),
        child: Row(
          spacing: AppSpacing.sSpacing,
          children: [
            const SmallIcon(
              icon: Icons.language_rounded,
              color: AppColors.textPrimary,
            ),
            Text(
              context.locale.languageCode.toUpperCase(),
              style: context.tt.labelLarge!.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
