import 'package:flutter/material.dart';
import 'package:hourly/common/app_colors.dart';
import 'package:hourly/common/app_spacing.dart';
import 'package:hourly/common/extensions/theme_extensions.dart';
import 'package:hourly/widgets/date_time_form.dart';

class HoursWorkedDialog extends StatelessWidget {
  const HoursWorkedDialog({super.key});
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("Hours worked", style: context.tt.titleMedium),
      content: Column(
        spacing: AppSpacing.mSpacing,
        mainAxisSize: MainAxisSize.min,
        children: [
          DateTimeForm(onDateTimeChanged: (_) {}, initDateTime: DateTime.now()),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text("Cancel", style: context.tt.labelLarge),
        ),
        TextButton(
          onPressed: () {},
          child: Text(
            "Confirm",
            style: context.tt.labelLarge!.copyWith(
              color: AppColors.accentPrimary,
            ),
          ),
        ),
      ],
    );
  }
}
