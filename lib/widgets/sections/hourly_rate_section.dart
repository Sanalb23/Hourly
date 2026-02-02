import 'package:flutter/material.dart';
import 'package:hourly/common/styles/app_colors.dart';
import 'package:hourly/common/app_icons/standard_icon.dart';
import 'package:hourly/common/styles/app_spacing.dart';
import 'package:hourly/common/styles/app_styles.dart';
import 'package:hourly/common/extensions/theme_extensions.dart';

class HourlyRateSection extends StatelessWidget {
  const HourlyRateSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AppSpacing.sSpacing,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("YOUR HOURLY RATE", style: context.tt.labelLarge),
        const _HourlyRateInputField(),
      ],
    );
  }
}

class _HourlyRateInputField extends StatefulWidget {
  const _HourlyRateInputField();

  @override
  State<_HourlyRateInputField> createState() => _HourlyRateInputFieldState();
}

class _HourlyRateInputFieldState extends State<_HourlyRateInputField> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        TextFormField(
          style: context.tt.bodyLarge,
          controller: _controller,
          keyboardType: TextInputType.numberWithOptions(),
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppSpacing.xxlSpacing,
            ),
            fillColor: AppColors.surface1,
            hint: Text("0.00", style: context.tt.labelLarge),
          ),
          onChanged: (value) => setState(() {}),
        ),
        Positioned.fill(
          left: AppSpacing.sSpacing,
          child: Align(
            alignment: AlignmentGeometry.centerLeft,
            child: AnimatedContainer(
              duration: AppStyles.animationsDuration,
              child: StandardIcon(
                icon: Icons.attach_money_rounded,
                color: _controller.text.isNotEmpty ? Colors.white : null,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
