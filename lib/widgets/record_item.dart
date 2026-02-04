import 'package:flutter/material.dart';
import 'package:hourly/common/app_border_radius.dart';
import 'package:hourly/common/app_colors.dart';
import 'package:hourly/common/app_icons/standard_icon.dart';
import 'package:hourly/common/app_spacing.dart';
import 'package:hourly/common/app_styles.dart';
import 'package:hourly/common/extensions/theme_extensions.dart';
import 'package:hourly/widgets/date_time_form.dart';

class RecordItem extends StatelessWidget {
  const RecordItem({super.key});

  @override
  Widget build(BuildContext context) {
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
            children: [
              Text("SAT, February 1", style: context.tt.labelLarge),
              Text("2 h", style: context.tt.displayMedium),
            ],
          ),
          Spacer(),
          Row(
            spacing: AppSpacing.mSpacing,
            children: [
              IconButton(
                onPressed: () => _showEditRecordPanel(context),
                icon: StandardIcon(
                  icon: Icons.edit_outlined,
                  color: Colors.teal,
                ),
              ),
              IconButton(
                onPressed: () {},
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

Future<void> _showEditRecordPanel(BuildContext context) {
  return showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text("Edit Record", style: context.tt.titleLarge),
      content: DateTimeForm(
        onDateTimeChanged: (_) {},
        initDateTime: DateTime.now(),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Text("Cancel", style: context.tt.labelLarge),
        ),
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Text(
            "Save",
            style: context.tt.labelLarge!.copyWith(
              color: AppColors.accentPrimary,
            ),
          ),
        ),
      ],
    ),
  );
}
