import 'package:flutter/material.dart';
import 'package:flutter_time_picker_spinner/flutter_time_picker_spinner.dart';
import 'package:hourly/common/extensions/date_time_extensions.dart';
import 'package:hourly/common/styles/app_border_radius.dart';
import 'package:hourly/common/styles/app_colors.dart';
import 'package:hourly/common/app_icons/standard_icon.dart';
import 'package:hourly/common/styles/app_spacing.dart';
import 'package:hourly/common/extensions/theme_extensions.dart';

class DateTimeForm extends StatelessWidget {
  final ValueChanged<DateTime> onDateTimeChanged;
  final DateTime initDateTime;
  const DateTimeForm({
    super.key,
    required this.onDateTimeChanged,
    required this.initDateTime,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AppSpacing.mSpacing,
      mainAxisSize: MainAxisSize.min,
      children: [
        _TimePicker(widget: this, initTime: initDateTime),

        Stack(
          children: [
            SizedBox(
              width: double.infinity,
              height: 45,
              child: _DateButton(dateTime: initDateTime, widget: this),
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

class _DateButton extends StatefulWidget {
  const _DateButton({required this.dateTime, required this.widget});

  final DateTime dateTime;
  final DateTimeForm widget;

  @override
  State<_DateButton> createState() => _DateButtonState();
}

class _DateButtonState extends State<_DateButton> {
  late DateTime date;

  @override
  void initState() {
    super.initState();

    date = widget.dateTime;
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isToday =
        date.year == now.year && date.month == now.month && date.day == now.day;

    return ElevatedButton(
      onPressed: () => _selectDate(
        context,
        selectedDate: widget.dateTime,
        onDateChanged: (value) => setState(() {
          date = value;

          widget.widget.onDateTimeChanged(value);
        }),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.surface2,
        shape: RoundedRectangleBorder(
          borderRadius: AppBorderRadius.buttonRadius,
        ),
      ),
      child: Text(
        isToday ? "Today" : date.toShortDateString(),
        style: context.tt.bodyLarge,
      ),
    );
  }
}

Future<void> _selectDate(
  BuildContext context, {
  DateTime? selectedDate,
  ValueChanged<DateTime>? onDateChanged,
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
    onDateChanged?.call(pickedDate);
  }
}

class _TimePicker extends StatelessWidget {
  final DateTimeForm widget;
  final DateTime? initTime;
  const _TimePicker({this.initTime, required this.widget});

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
          time: initTime,
          is24HourMode: true,
          normalTextStyle: context.tt.labelLarge!,
          highlightedTextStyle: context.tt.titleLarge!,
          itemHeight: 40,
          spacing: AppSpacing.sSpacing,
          alignment: Alignment.center,
          isForce2Digits: true,
          onTimeChange: (value) => widget.onDateTimeChanged.call(value),
        ),
        Text(":", style: context.tt.titleLarge),
      ],
    );
  }
}
