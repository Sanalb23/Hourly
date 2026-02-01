import 'package:flutter/material.dart';
import 'package:hourly/common/app_colors.dart';
import 'package:hourly/common/app_icons/small_icon.dart';
import 'package:hourly/common/app_icons/standard_icon.dart';
import 'package:hourly/common/app_spacing.dart';
import 'package:hourly/common/extensions/theme_extensions.dart';
import 'package:hourly/widgets/record_item.dart';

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
                    _showNewShiftPanel(context);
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
                TextButton(
                  onPressed: () {},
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
                ),
              ],
            ),
          ],
        ),
        Expanded(child: _RecordsList()),
      ],
    );
  }
}

class _RecordsList extends StatelessWidget {
  const _RecordsList();

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: 10,
      separatorBuilder: (context, index) =>
          SizedBox(height: AppSpacing.sSpacing),
      itemBuilder: (context, index) => RecordItem(),
    );
  }
}

Future<void> _showNewShiftPanel(BuildContext context) {
  return showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text("New shift", style: context.tt.titleMedium),
      content: Column(
        spacing: AppSpacing.mSpacing,
        mainAxisSize: MainAxisSize.min,
        children: [
          TextFormField(
            autofocus: true,
            style: context.tt.bodyLarge,
            decoration: InputDecoration(
              fillColor: AppColors.background,
              hint: Text("Hours worked today...", style: context.tt.labelLarge),
            ),
          ),
          Row(
            spacing: AppSpacing.sSpacing,
            children: [
              SmallIcon(icon: Icons.date_range_rounded),
              Text(
                "Will be registered with today´s date automatically.",
                style: context.tt.labelLarge,
              ),
            ],
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {},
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
    ),
  );
}
