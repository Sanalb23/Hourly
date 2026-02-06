import 'package:flutter/material.dart';
import 'package:hourly/models/time_entry.dart';
import 'package:hourly/widgets/hours_worked_dialog/hours_worked_dialog.dart';

Future<void> showHoursWorkedDialog(
  BuildContext context, {
  (int, TimeEntry)? entry,
}) {
  return showDialog(
    context: context,
    builder: (context) => HoursWorkedDialog(initEntry: entry),
  );
}
