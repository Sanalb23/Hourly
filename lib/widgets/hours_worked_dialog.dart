import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hourly/common/styles/app_colors.dart';
import 'package:hourly/common/extensions/theme_extensions.dart';
import 'package:hourly/models/time_entry.dart';
import 'package:hourly/providers/entry_notifier.dart';
import 'package:hourly/widgets/date_time_form.dart';

class HoursWorkedDialog extends ConsumerStatefulWidget {
  final int? entryKey;
  const HoursWorkedDialog({super.key, this.entryKey});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _HoursWorkedDialogState();
}

class _HoursWorkedDialogState extends ConsumerState<HoursWorkedDialog> {
  late TimeEntry entry;

  @override
  void initState() {
    super.initState();
    entry = widget.entryKey == null
        ? TimeEntry(date: DateTime.now(), hours: 0, minutes: 0)
        : ref.read(entriesProvider.notifier).getTimeEntry(widget.entryKey!);
  }

  @override
  Widget build(BuildContext context) {
    final provider = ref.read(entriesProvider.notifier);

    return AlertDialog(
      title: Text("Hours worked", style: context.tt.titleMedium),
      content: DateTimeForm(
        onDateTimeChanged: (newEntry) => setState(() {
          entry = newEntry;
          print("entry modificada, redibujando");
        }),
        entry: entry,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text("Cancel", style: context.tt.labelLarge),
        ),
        TextButton(
          onPressed: () {
            if (widget.entryKey == null) {
              provider.addTimeEntry(entry);
            } else {
              provider.updateTimeEntry(widget.entryKey!, entry);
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
