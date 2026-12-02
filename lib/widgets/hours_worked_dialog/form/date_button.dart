import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:hourly/common/extensions/date_extensions.dart';
import 'package:hourly/common/extensions/theme_extensions.dart';
import 'package:hourly/common/styles/app_border_radius.dart';
import 'package:hourly/common/styles/app_colors.dart';
import 'package:hourly/widgets/hours_worked_dialog/form/date_time_form.dart';

class DateButton extends StatelessWidget {
  const DateButton({super.key, required this.initDate, required this.form});

  final DateTime initDate;
  final DateTimeForm form;

  @override
  Widget build(BuildContext context) {
    final date = initDate;
    final now = DateTime.now();

    final isToday =
        date.year == now.year && date.month == now.month && date.day == now.day;

    return ElevatedButton(
      onPressed: () => _selectDate(
        context,
        selectedDate: date,
        onDateChanged: (value) => {
          form.onDateTimeChanged(form.entry.copyWith(date: value)),
        },
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.surface2,
        shape: RoundedRectangleBorder(
          borderRadius: AppBorderRadius.buttonRadius,
        ),
      ),
      child: Text(
        isToday
            ? context.tr('dates.today')
            : date.toShortDateString(context: context),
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
    locale: context.locale,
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
