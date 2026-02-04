import 'package:flutter/material.dart';
import 'package:flutter_time_picker_spinner/flutter_time_picker_spinner.dart';
import 'package:hourly/common/app_border_radius.dart';
import 'package:hourly/common/app_colors.dart';
import 'package:hourly/common/app_icons/standard_icon.dart';
import 'package:hourly/common/app_spacing.dart';
import 'package:hourly/common/extensions/theme_extensions.dart';

class DateTimeForm extends StatefulWidget {
  final ValueChanged<DateTime> onDateTimeChanged;
  final DateTime initDateTime;
  const DateTimeForm({
    super.key,
    required this.onDateTimeChanged,
    required this.initDateTime,
  });

  @override
  State<DateTimeForm> createState() => _DateTimeFormState();
}

class _DateTimeFormState extends State<DateTimeForm> {
  @override
  Widget build(BuildContext context) {
    final dateTime = widget.initDateTime;
    final now = DateTime.now();
    final isToday =
        dateTime.year == now.year &&
        dateTime.month == now.month &&
        dateTime.day == now.day;

    return Column(
      spacing: AppSpacing.mSpacing,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Time worked:", style: context.tt.bodyLarge),

            _TimePicker(
              initTime: dateTime,
              onChanged: (value) => widget.onDateTimeChanged.call(value),
            ),
          ],
        ),

        Stack(
          children: [
            SizedBox(
              width: double.infinity,
              height: 45,
              child: ElevatedButton(
                onPressed: () => _selectDate(
                  context,
                  selectedDate: dateTime,
                  onChanged: (value) => widget.onDateTimeChanged.call(value),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.surface2,
                  shape: RoundedRectangleBorder(
                    borderRadius: AppBorderRadius.buttonRadius,
                  ),
                ),
                child: Text(
                  isToday
                      ? "Today"
                      : "${dateTime.year}/${dateTime.month}/${dateTime.day}",
                  style: context.tt.bodyLarge,
                ),
              ),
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

Future<void> _selectDate(
  BuildContext context, {
  DateTime? selectedDate,
  required ValueChanged<DateTime> onChanged,
}) async {
  final DateTime? initDate = selectedDate;

  final DateTime? pickedDate = await showDatePicker(
    context: context,
    initialDate: initDate,
    firstDate: DateTime(DateTime.now().subtract(Duration(days: 365)).year),
    lastDate: DateTime(DateTime.now().add(Duration(days: 365)).year),
    builder: (context, child) {
      return Theme(
        data: Theme.of(context).copyWith(
          datePickerTheme: DatePickerThemeData(
            cancelButtonStyle: TextButton.styleFrom(
              foregroundColor: AppColors.textSecondary,
              textStyle: context.tt.labelLarge,
            ),
            confirmButtonStyle: TextButton.styleFrom(
              foregroundColor: AppColors.accentPrimary,
              textStyle: context.tt.labelLarge,
            ),
            dayStyle: context.tt.bodyLarge,
          ),
        ),
        child: child!,
      );
    },
  );

  if (pickedDate != null && pickedDate != selectedDate) {
    onChanged.call(pickedDate);
  }
}

class _TimePicker extends StatelessWidget {
  final ValueChanged<DateTime> onChanged;
  final DateTime? initTime;
  const _TimePicker({required this.onChanged, this.initTime});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        TimePickerSpinner(
          time: initTime,
          is24HourMode: true,
          normalTextStyle: context.tt.labelLarge!,
          highlightedTextStyle: context.tt.titleLarge!,
          itemHeight: 40,
          spacing: AppSpacing.sSpacing,
          alignment: Alignment.center,
          isForce2Digits: true,
          onTimeChange: (value) => onChanged.call(value),
        ),
        Positioned.fill(
          child: Align(
            alignment: Alignment.center,
            child: Text(":", style: context.tt.titleLarge),
          ),
        ),
      ],
    );
  }
}
