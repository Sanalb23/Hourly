import 'package:flutter/material.dart';
import 'package:hourly/common/styles/app_border_radius.dart';
import 'package:hourly/common/styles/app_colors.dart';
import 'package:hourly/common/app_icons/small_icon.dart';
import 'package:hourly/common/styles/app_spacing.dart';
import 'package:hourly/common/styles/app_styles.dart';
import 'package:hourly/common/extensions/theme_extensions.dart';

class StatsContainer extends StatelessWidget {
  final Widget content;
  final String title;
  final IconData icon;
  final Color? color;
  final CrossAxisAlignment? alignment;
  final List<Widget>? actions;

  const StatsContainer({
    super.key,
    required this.content,
    required this.title,
    required this.icon,
    this.color,
    this.alignment,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topRight,
      children: [
        Container(
          padding: AppStyles.xxlPadding,
          height: 150,
          decoration: BoxDecoration(
            borderRadius: AppBorderRadius.cardRadius,
            color: color ?? AppColors.surface2,
          ),
          child: Column(
            crossAxisAlignment: alignment ?? CrossAxisAlignment.start,
            children: [
              Row(
                spacing: AppSpacing.sSpacing,
                children: [
                  SmallIcon(icon: icon),
                  Flexible(
                    child: Text(
                      title,
                      style: context.tt.labelLarge,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              Spacer(),
              Expanded(child: content),
            ],
          ),
        ),

        if (actions != null) ...{
          Padding(
            padding: AppStyles.xxlPadding / 2,
            child: Column(children: actions!),

            /*
            if need 3+ actions

            actions!.length < 3 ?
            Column(children: actions!): dropdownButton 
            */
          ),
        },
      ],
    );
  }
}
