import 'package:flutter/material.dart';
import 'package:hourly/widgets/hours_worked_dialog.dart';

Future<void> showHoursWorkedDialog(BuildContext context, {int? entryKey}) {
  return showDialog(
    context: context,
    builder: (context) => HoursWorkedDialog(entryKey: entryKey),
  );
}
