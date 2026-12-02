import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hourly/common/styles/app_colors.dart';
import 'package:hourly/common/app_icons/standard_icon.dart';
import 'package:hourly/common/styles/app_spacing.dart';
import 'package:hourly/common/extensions/theme_extensions.dart';
import 'package:hourly/common/functions/show_hours_worked_dialog.dart';
import 'package:hourly/providers/main_content/entries_list_provider.dart';
import 'package:hourly/widgets/sections/entries_section/filter_list_button.dart';
import 'package:hourly/widgets/sections/entries_section/entries_list.dart';

class EntriesSection extends StatelessWidget {
  const EntriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                context.tr('entries.title'),
                style: context.tt.titleMedium,
                overflow: TextOverflow.ellipsis,
              ),
            ),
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
                        context.tr('entries.new_shift'),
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
        Divider(height: AppSpacing.mSpacing),
        FilterListButton(),
        Expanded(child: EntriesList()),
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
        ref.read(entriesListProvider.notifier).clearAllEntries();
      }),
      child: Row(
        children: [
          StandardIcon(
            icon: Icons.delete_rounded,
            color: AppColors.accentDestructive,
          ),
          Text(
            context.tr('entries.clear_all'),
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
        title: Text(
          context.tr('dialogs.delete_all.title'),
          style: context.tt.titleMedium,
        ),
        content: Text(
          context.tr('dialogs.delete_all.content'),
          style: context.tt.bodyLarge,
        ),
        actions: [
          TextButton(
            child: Text(
              context.tr('common.cancel'),
              style: context.tt.labelLarge,
            ),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          TextButton(
            child: Text(
              context.tr('common.delete'),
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
