import 'package:flutter/material.dart';
import 'package:hourly/common/styles/app_colors.dart';

class SmallIcon extends StatelessWidget {
  final IconData icon;
  final Color? color;
  const SmallIcon({super.key, required this.icon, this.color});

  @override
  Widget build(BuildContext context) {
    return Icon(icon, color: color ?? AppColors.textSecondary, size: 16);
  }
}
