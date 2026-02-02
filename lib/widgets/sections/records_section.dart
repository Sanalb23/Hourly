import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hourly/common/styles/app_colors.dart';
import 'package:hourly/common/app_icons/standard_icon.dart';
import 'package:hourly/common/styles/app_spacing.dart';
import 'package:hourly/common/extensions/theme_extensions.dart';
import 'package:hourly/common/functions/show_hours_worked_dialog.dart';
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

class _RecordsList extends ConsumerWidget {
  const _RecordsList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entryKeysSet = ref.watch(entriesProvider);
    final entryKeysListReversed = entryKeysSet.toList().reversed.toList();

    return ListView.separated(
      itemCount: entryKeysListReversed.length,
      separatorBuilder: (context, index) =>
          SizedBox(height: AppSpacing.sSpacing),
      itemBuilder: (context, index) => TimeEntryItem(
        entryKey: entryKeysListReversed[index],
        key: ValueKey(entryKeysListReversed[index]),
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
