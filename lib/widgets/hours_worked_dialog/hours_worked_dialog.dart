import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hourly/common/styles/app_colors.dart';
import 'package:hourly/common/extensions/theme_extensions.dart';
import 'package:hourly/models/time_entry.dart';
import 'package:hourly/providers/main_content/entries_list_provider.dart';
import 'package:hourly/widgets/hours_worked_dialog/form/date_time_form.dart';

class HoursWorkedDialog extends ConsumerStatefulWidget {
  final (int, TimeEntry)? initEntry;
  const HoursWorkedDialog({super.key, this.initEntry});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _HoursWorkedDialogState();
}

class _HoursWorkedDialogState extends ConsumerState<HoursWorkedDialog> {
  late TimeEntry entry;

  @override
  void initState() {
    super.initState();
    entry = widget.initEntry == null
        ? TimeEntry(date: DateTime.now(), hours: 0, minutes: 0)
        : widget.initEntry!.$2;
  }

  @override
  Widget build(BuildContext context) {
    final entriesProvider = ref.read(entriesListProvider.notifier);

    return AlertDialog(
      title: Text(
        context.tr('dialogs.hours_worked.title'),
        style: context.tt.titleMedium,
      ),
      content: DateTimeForm(
        onDateTimeChanged: (newEntry) => setState(() {
          entry = newEntry;
        }),
        entry: entry,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.tr('common.cancel'), style: context.tt.labelLarge),
        ),
        TextButton(
          onPressed: () {
            if (widget.initEntry == null) {
              entriesProvider.addEntry(entry);
            } else {
              entriesProvider.updateEntry(widget.initEntry!.$1, entry);
            }

            Navigator.pop(context);
          },
          child: Text(
            context.tr('common.confirm'),
            style: context.tt.labelLarge!.copyWith(
              color: AppColors.accentPrimary,
            ),
          ),
        ),
      ],
    );
  }
}
