import 'package:flutter/material.dart';
import 'package:hourly/common/styles/app_colors.dart';
import 'package:hourly/common/styles/app_spacing.dart';
import 'package:hourly/common/styles/app_styles.dart';
import 'package:hourly/common/extensions/theme_extensions.dart';
import 'package:hourly/widgets/sections/hourly_rate_section.dart';
import 'package:hourly/widgets/sections/records_section.dart';
import 'package:hourly/widgets/sections/stats_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.surface2,
        title: Row(
          spacing: AppSpacing.sSpacing,
          children: [
            const Icon(
              Icons.access_time_rounded,
              color: AppColors.accentPrimary,
              size: 40,
            ),
            Text("Hourly", style: context.tt.displayMedium),
          ],
        ),
      ),

      body: Padding(
        padding: AppStyles.xlPadding,
        child: Column(
          spacing: AppSpacing.xlSpacing,
          children: [
            HourlyRateSection(),
            StatsSection(),
            Expanded(child: RecordsSection()),
          ],
        ),
      ),
    );
  }
}
