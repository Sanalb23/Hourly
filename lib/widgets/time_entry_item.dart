import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hourly/common/extensions/date_extensions.dart';
import 'package:hourly/common/extensions/durations_extensions.dart';
import 'package:hourly/common/styles/app_border_radius.dart';
import 'package:hourly/common/styles/app_colors.dart';
import 'package:hourly/common/app_icons/standard_icon.dart';
import 'package:hourly/common/styles/app_spacing.dart';
import 'package:hourly/common/styles/app_styles.dart';
import 'package:hourly/common/extensions/theme_extensions.dart';
import 'package:hourly/common/functions/show_hours_worked_dialog.dart';
import 'package:hourly/providers/entry_notifier.dart';
import 'package:hourly/widgets/time_text.dart';

class TimeEntryItem extends ConsumerWidget {
  final int entryKey;
  const TimeEntryItem({super.key, required this.entryKey});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entry = ref.read(entriesProvider.notifier).getTimeEntry(entryKey);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: AppBorderRadius.cardRadius,
        color: AppColors.surface2,
      ),
      padding: AppStyles.xlPadding,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            spacing: AppSpacing.sSpacing,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                entry.date.toShortDateString(),
                style: context.tt.labelLarge,
              ),
              TimeText(
                totalTime: entry.duration,
                textStyle: context.tt.displaySmall,
              ),
            ],
          ),
          Spacer(),
          Row(
            spacing: AppSpacing.mSpacing,
            children: [
              IconButton(
                onPressed: () =>
                    showHoursWorkedDialog(context, entryKey: entryKey),
                icon: StandardIcon(
                  icon: Icons.edit_outlined,
                  color: Colors.teal,
                ),
              ),
              IconButton(
                onPressed: () => _showDeleteConfirmationDialog(
                  context,
                  () => ref
                      .read(entriesProvider.notifier)
                      .removeTimeEntry(entryKey),
                ),
                icon: StandardIcon(
                  icon: Icons.delete_outline_rounded,
                  color: AppColors.accentDestructive,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

Future<void> _showDeleteConfirmationDialog(
  BuildContext context,
  VoidCallback onConfirm,
) {
  return showDialog<void>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text('Delete Record', style: context.tt.titleMedium),
        content: Text(
          'Are you sure you want to delete this record?',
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
