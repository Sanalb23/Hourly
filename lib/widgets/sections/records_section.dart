import 'package:automatic_animated_list/automatic_animated_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hourly/common/styles/app_colors.dart';
import 'package:hourly/common/app_icons/standard_icon.dart';
import 'package:hourly/common/styles/app_spacing.dart';
import 'package:hourly/common/extensions/theme_extensions.dart';
import 'package:hourly/common/functions/show_hours_worked_dialog.dart';
import 'package:hourly/models/time_entry.dart';
import 'package:hourly/providers/entry_notifier.dart';
import 'package:hourly/widgets/time_entry_item.dart';

class RecordsSection extends StatelessWidget {
  const RecordsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.sSpacing,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("RECENT RECORDS", style: context.tt.titleMedium),
            Row(
              children: [
                TextButton(
                  onPressed: () {
                    showHoursWorkedDialog(context);
                  },
                  child: Row(
                    children: [
                      StandardIcon(
                        icon: Icons.add_rounded,
                        color: AppColors.textPrimary,
                      ),
                      Text(
                        "New shift",
                        style: context.tt.labelLarge!.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
                _ClearAllButton(),
              ],
            ),
          ],
        ),
        Expanded(child: _RecordsList()),
      ],
    );
  }
}

class _ClearAllButton extends ConsumerWidget {
  const _ClearAllButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return TextButton(
      onPressed: () => _showDeleteAllConfirmationDialog(context, () {
        ref.read(entriesProvider.notifier).clearAllEntries();
      }),
      child: Row(
        children: [
          StandardIcon(
            icon: Icons.delete_rounded,
            color: AppColors.accentDestructive,
          ),
          Text(
            "Clear All",
            style: context.tt.labelLarge!.copyWith(
              color: AppColors.accentDestructive,
            ),
          ),
        ],
      ),
    );
  }
}

Future<void> _showDeleteAllConfirmationDialog(
  BuildContext context,
  VoidCallback onConfirm,
) {
  return showDialog<void>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text('Delete Records', style: context.tt.titleMedium),
        content: Text(
          'Are you sure you want to delete all records?',
          style: context.tt.bodyLarge,
        ),
        actions: [
          TextButton(
            child: Text('Cancel', style: context.tt.labelLarge),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          TextButton(
            child: Text(
              'Delete',
              style: context.tt.labelLarge!.copyWith(
                color: AppColors.accentDestructive,
              ),
            ),
            onPressed: () {
              onConfirm();
              Navigator.of(context).pop();
            },
          ),
        ],
      );
    },
  );
}

class _RecordsList extends ConsumerWidget {
  const _RecordsList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entryKeys = ref.watch(entriesProvider).toList();
    final List<TimeEntry> entryObjects = ref
        .read(entriesProvider.notifier)
        .getAllEntries();

    final List<TimeEntryItem> entries = [];
    for (var i = entryKeys.length - 1; i >= 0; i--) {
      entries.add(
        TimeEntryItem(
          entry: entryObjects[i],
          entryKey: entryKeys[i],
          key: Key(entryKeys[i].toString()),
        ),
      );
    }

    return AutomaticAnimatedList<TimeEntryItem>(
      items: entries,
      itemBuilder: (BuildContext context, item, Animation<double> animation) =>
          FadeTransition(
            key: Key(key.toString()),
            opacity: animation,
            child: SizeTransition(
              sizeFactor: CurvedAnimation(
                parent: animation,
                curve: Curves.easeOut,
                reverseCurve: Curves.easeIn,
              ),
              child: Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.mSpacing),
                child: item,
              ),
            ),
          ),
      keyingFunction: (key) => Key(key.toString()),
    );
  }
}
