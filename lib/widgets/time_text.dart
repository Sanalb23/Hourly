import 'package:animated_text_lerp/animated_text_lerp.dart';
import 'package:flutter/material.dart';
import 'package:hourly/common/extensions/theme_extensions.dart';
import 'package:hourly/common/styles/app_colors.dart';
import 'package:hourly/common/styles/app_spacing.dart';
import 'package:hourly/common/styles/app_styles.dart';

class TimeText extends StatelessWidget {
  const TimeText({super.key, required this.totalTime, this.textStyle});

  final Duration totalTime;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _AnimatedTimeTextFormatted(
          time: totalTime.inHours,
          textStyle: textStyle,
        ),
        Text(":", style: textStyle ?? context.tt.displayMedium),
        _AnimatedTimeTextFormatted(
          time: totalTime.inMinutes.remainder(60),
          textStyle: textStyle,
        ),
        SizedBox(width: AppSpacing.sSpacing),
        Text(
          "h",
          style: textStyle == null
              ? context.tt.displayMedium!.copyWith(
                  color: AppColors.textSecondary,
                )
              : textStyle!.copyWith(color: AppColors.textSecondary),
        ),
      ],
    );
  }
}

class _AnimatedTimeTextFormatted extends StatelessWidget {
  final int time;
  final TextStyle? textStyle;
  const _AnimatedTimeTextFormatted({required this.time, this.textStyle});

  @override
  Widget build(BuildContext context) {
    return AnimatedNumberText(
      time,
      duration: AppStyles.numbersAnimationsDuration,
      style: textStyle ?? context.tt.displayMedium,
      formatter: (value) => value < 10 ? "0$value" : value.toString(),
    );
  }
}
