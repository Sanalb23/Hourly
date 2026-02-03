import 'package:animated_text_lerp/animated_text_lerp.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hourly/common/app_icons/small_icon.dart';
import 'package:hourly/common/extensions/durations_extensions.dart';
import 'package:hourly/common/functions/copy_to_clipboard.dart';
import 'package:hourly/common/styles/app_colors.dart';
import 'package:hourly/common/styles/app_spacing.dart';
import 'package:hourly/common/extensions/theme_extensions.dart';
import 'package:hourly/common/styles/app_styles.dart';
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
      content: _EarningsText(
        totalEarningsString: totalEarningsString,
        value: int.parse(totalEarningsString),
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

class _EarningsText extends StatefulWidget {
  const _EarningsText({required this.totalEarningsString, required this.value});

  final String totalEarningsString;
  final int value;

  @override
  State<_EarningsText> createState() => _EarningsTextState();
}

class _EarningsTextState extends State<_EarningsText>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationsController;
  late int lastValue;

  @override
  void initState() {
    super.initState();

    _animationsController = AnimationController(
      vsync: this,
      duration: 1.seconds,
    );
    lastValue = widget.value;
  }

  @override
  void dispose() {
    super.dispose();
    _animationsController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Color animatedTextColor = AppColors.accentPrimary;
    String animatedTextString = "";

    if (widget.value != lastValue) {
      final currIsGreaterThanLast = widget.value > lastValue;

      animatedTextColor = currIsGreaterThanLast
          ? Colors.lightGreen
          : AppColors.accentDestructive;

      _animationsController.forward(from: 0);

      final animatedTextStringValue = widget.value - lastValue;

      animatedTextString = currIsGreaterThanLast
          ? "+ \$$animatedTextStringValue"
          : "- \$${-animatedTextStringValue}";

      lastValue = widget.value;
    }

    return Stack(
      children: [
        AnimatedNumberText(
          widget.value,
          duration: AppStyles.animationsDuration * 2,
          style: context.tt.displayMedium!.copyWith(color: AppColors.surface2),
          formatter: (value) => "\$$value",
        ),
        Positioned.fill(
          right: AppSpacing.sSpacing,
          child:
              Align(
                    alignment: Alignment.topRight,
                    child: Text(
                      animatedTextString,
                      style: context.tt.labelLarge!.copyWith(
                        color: animatedTextColor,
                        overflow: TextOverflow.visible,
                        fontSize: 15,
                      ),
                      softWrap: false,
                    ),
                  )
                  .animate(controller: _animationsController)
                  .fadeIn(duration: AppStyles.animationsDuration)
                  .moveY(begin: 0, end: -35, duration: 1.2.seconds)
                  .fadeOut(delay: 0.5.seconds, duration: 0.5.seconds),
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
