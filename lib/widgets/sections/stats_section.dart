import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hourly/common/app_icons/small_icon.dart';
import 'package:hourly/common/extensions/durations_extensions.dart';
import 'package:hourly/common/functions/copy_to_clipboard.dart';
import 'package:hourly/common/styles/app_colors.dart';
import 'package:hourly/common/styles/app_spacing.dart';
import 'package:hourly/common/extensions/theme_extensions.dart';
import 'package:hourly/providers/entry_notifier.dart';
import 'package:hourly/providers/hourly_rate_notifier.dart';
import 'package:hourly/widgets/stats_container.dart';

class StatsSection extends ConsumerWidget {
  const StatsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(entriesProvider);

    return Row(
      spacing: AppSpacing.mSpacing,
      children: [
        Flexible(child: TotalTimePanel()),
        Flexible(child: TotalEarningsPanel()),
      ],
    );
  }
}

class TotalEarningsPanel extends ConsumerWidget {
  const TotalEarningsPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(hourlyRateProvider);
    final hourlyRate = ref.read(hourlyRateProvider.notifier);

    final totalEarnings = ref
        .read(entriesProvider.notifier)
        .getAllEntries()
        .fold<double>(
          0.0,
          (previousValue, element) =>
              previousValue +
              element.duration.toHoursDecimal() * hourlyRate.getHourlyRate(),
        );

    final totalEarningsString = totalEarnings.toStringAsFixed(0);

    return StatsContainer(
      content: Text(
        "\$$totalEarningsString",
        style: context.tt.displayMedium!.copyWith(color: AppColors.surface2),
      ),
      title: "EARNINGS",
      icon: Icons.wallet_rounded,
      color: AppColors.accentPrimary,
      actions: [
        IconButton(
          onPressed: () {
            copyToClipboard(totalEarningsString);
          },
          icon: const SmallIcon(icon: Icons.copy),
        ),
      ],
    );
  }
}

class TotalTimePanel extends ConsumerWidget {
  const TotalTimePanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entries = ref.read(entriesProvider.notifier).getAllEntries();

    final totalTime = entries.fold<Duration>(
      Duration.zero,
      (previousValue, element) =>
          previousValue +
          Duration(hours: element.hours, minutes: element.minutes),
    );

    return StatsContainer(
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
    );
  }
}
