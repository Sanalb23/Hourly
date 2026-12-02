import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';

const _dayKeys = [
  'dates.days.mon',
  'dates.days.tue',
  'dates.days.wed',
  'dates.days.thu',
  'dates.days.fri',
  'dates.days.sat',
  'dates.days.sun',
];

const _monthKeys = [
  'dates.months.jan',
  'dates.months.feb',
  'dates.months.mar',
  'dates.months.apr',
  'dates.months.may',
  'dates.months.jun',
  'dates.months.jul',
  'dates.months.aug',
  'dates.months.sep',
  'dates.months.oct',
  'dates.months.nov',
  'dates.months.dec',
];

String localizedShortMonth(int month, {BuildContext? context}) {
  return _monthKeys[month - 1].tr(context: context);
}

extension DateExtensions on DateTime {
  String toShortDateString({BuildContext? context}) {
    final dayText = _dayKeys[weekday - 1].tr(context: context);
    final monthText = localizedShortMonth(month, context: context);

    return "$dayText, $day $monthText $year";
  }
}
