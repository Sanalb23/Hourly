import 'package:flutter/material.dart';
import 'package:hourly/common/styles/app_colors.dart';
import 'package:hourly/common/styles/app_spacing.dart';
import 'package:hourly/common/extensions/theme_extensions.dart';
import 'package:hourly/widgets/stats_container.dart';

class StatsSection extends StatelessWidget {
  const StatsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.mSpacing,
      children: [
        Flexible(
          child: StatsContainer(
            content: Row(
              spacing: AppSpacing.sSpacing,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text("0", style: context.tt.displayMedium),
                Text("h", style: context.tt.labelLarge),
              ],
            ),
            title: "HOURS",
            icon: Icons.access_time_rounded,
          ),
        ),
        Flexible(
          child: StatsContainer(
            content: Text(
              "\$0.00",
              style: context.tt.displayMedium!.copyWith(
                color: AppColors.background,
              ),
            ),
            title: "EARNINGS",
            icon: Icons.wallet_rounded,
            color: AppColors.accentPrimary,
          ),
        ),
      ],
    );
  }
}
