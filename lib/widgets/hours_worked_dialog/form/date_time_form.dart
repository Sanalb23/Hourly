import 'package:flutter/material.dart';
import 'package:hourly/common/app_icons/standard_icon.dart';
import 'package:hourly/common/styles/app_spacing.dart';
import 'package:hourly/models/time_entry.dart';
import 'package:hourly/widgets/hours_worked_dialog/form/date_button.dart';
import 'package:hourly/widgets/hours_worked_dialog/form/time_picker.dart';

class DateTimeForm extends StatelessWidget {
  final ValueChanged<TimeEntry> onDateTimeChanged;
  final TimeEntry entry;
  const DateTimeForm({
    super.key,
    required this.onDateTimeChanged,
    required this.entry,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AppSpacing.mSpacing,
      mainAxisSize: MainAxisSize.min,
      children: [
        TimePicker(form: this, initDuration: entry.duration),

        Stack(
          children: [
            SizedBox(
              width: double.infinity,
              height: 45,
              child: DateButton(initDate: entry.date, form: this),
            ),
            Positioned.fill(
              left: AppSpacing.lSpacing,
              child: Align(
                alignment: Alignment.centerLeft,
                child: StandardIcon(icon: Icons.date_range_rounded),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
