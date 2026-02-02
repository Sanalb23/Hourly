import 'package:flutter/material.dart';
import 'package:hourly/widgets/hours_worked_dialog.dart';

Future<void> showHoursWorkedDialog(BuildContext context) {
  return showDialog(
    context: context,
    builder: (context) => HoursWorkedDialog(),
  );
}
