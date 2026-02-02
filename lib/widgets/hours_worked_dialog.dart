import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hourly/common/styles/app_colors.dart';
import 'package:hourly/common/extensions/date_time_extensions.dart';
import 'package:hourly/common/extensions/theme_extensions.dart';
import 'package:hourly/models/time_entry.dart';
import 'package:hourly/providers/entry_notifier.dart';
import 'package:hourly/widgets/date_time_form.dart';

class HoursWorkedDialog extends ConsumerWidget {
  final int? entryKey;
  const HoursWorkedDialog({super.key, this.entryKey});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(entriesProvider.notifier);

    final today = DateTime.now().date;

    TimeEntry entry = entryKey == null
        ? TimeEntry(dateTime: today)
        : provider.getTimeEntry(entryKey!);

    return AlertDialog(
      title: Text("Hours worked", style: context.tt.titleMedium),
      content: DateTimeForm(
        onDateTimeChanged: (newDateTime) {
          entry = entry.copyWith(dateTime: newDateTime);
        },
        initDateTime: today,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text("Cancel", style: context.tt.labelLarge),
        ),
        TextButton(
          onPressed: () {
            if (entryKey == null) {
              provider.addTimeEntry(entry);
            } else {
              provider.updateTimeEntry(entryKey!, entry);
            }

            Navigator.pop(context);
          },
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
