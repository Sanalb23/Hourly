import 'package:flutter/material.dart';
import 'package:flutter_time_picker_spinner/flutter_time_picker_spinner.dart';
import 'package:hourly/common/extensions/theme_extensions.dart';
import 'package:hourly/common/styles/app_border_radius.dart';
import 'package:hourly/common/styles/app_colors.dart';
import 'package:hourly/common/styles/app_spacing.dart';
import 'package:hourly/widgets/hours_worked_dialog/form/date_time_form.dart';

class TimePicker extends StatelessWidget {
  final DateTimeForm form;
  final Duration initDuration;
  const TimePicker({super.key, required this.initDuration, required this.form});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment(0, 0),
      children: [
        Container(
          height: 40,
          width: 120,
          decoration: BoxDecoration(
            borderRadius: AppBorderRadius.buttonRadius,
            color: AppColors.surface2,
          ),
        ),

        TimePickerSpinner(
          time: DateTime(0, 0, 0).add(initDuration),
          is24HourMode: true,
          normalTextStyle: context.tt.labelLarge!,
          highlightedTextStyle: context.tt.titleLarge!,
          itemHeight: 40,
          spacing: AppSpacing.sSpacing,
          alignment: Alignment.center,
          isForce2Digits: true,
          minutesInterval: 15,
          onTimeChange: (value) => form.onDateTimeChanged.call(
            form.entry.copyWith(
              duration: Duration(hours: value.hour, minutes: value.minute),
            ),
          ),
        ),
        Text(":", style: context.tt.titleLarge),
      ],
    );
  }
}
