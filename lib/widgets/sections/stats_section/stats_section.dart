import 'package:flutter/material.dart';

import 'package:hourly/common/styles/app_spacing.dart';
import 'package:hourly/widgets/sections/stats_section/panels/total_earnings_panel.dart';
import 'package:hourly/widgets/sections/stats_section/panels/total_time_panel.dart';

class StatsSection extends StatelessWidget {
  const StatsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.mSpacing,
      children: [
        Flexible(child: TotalTimePanel()),
        Flexible(child: TotalEarningsPanel()),
      ],
    );
  }
}
