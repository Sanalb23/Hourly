import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hourly/common/extensions/durations_extensions.dart';
import 'package:hourly/common/styles/app_colors.dart';
import 'package:hourly/common/styles/app_spacing.dart';
import 'package:hourly/common/extensions/theme_extensions.dart';
import 'package:hourly/providers/entry_notifier.dart';
import 'package:hourly/widgets/stats_container.dart';

class StatsSection extends ConsumerWidget {
  const StatsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(entriesProvider);

    final entries = ref.read(entriesProvider.notifier).getAllEntries();

    final totalTime = entries.fold<Duration>(
      Duration.zero,
      (previousValue, element) =>
          previousValue +
          Duration(hours: element.hours, minutes: element.minutes),
    );

    return Row(
      spacing: AppSpacing.mSpacing,
      children: [
        Flexible(
          child: StatsContainer(
            content: Row(
              spacing: AppSpacing.sSpacing,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  totalTime.toHoursMinutesString(),
                  style: context.tt.displayMedium,
                ),
                Text("h", style: context.tt.labelLarge),
              ],
            ),
            title: "TIME",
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
