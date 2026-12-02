import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hourly/common/styles/app_colors.dart';
import 'package:hourly/common/app_icons/standard_icon.dart';
import 'package:hourly/common/styles/app_spacing.dart';
import 'package:hourly/common/styles/app_styles.dart';
import 'package:hourly/common/extensions/theme_extensions.dart';
import 'package:hourly/providers/user_data/hourly_rate_provider.dart';

class HourlyRateSection extends StatelessWidget {
  const HourlyRateSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AppSpacing.sSpacing,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.tr('hourly_rate.title'), style: context.tt.labelLarge),
        const _HourlyRateInputField(),
      ],
    );
  }
}

class _HourlyRateInputField extends ConsumerStatefulWidget {
  const _HourlyRateInputField();
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _HourlyRateInputFieldState();
}

class _HourlyRateInputFieldState extends ConsumerState<_HourlyRateInputField> {
  final TextEditingController _controller = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  void setText() {
    final hourlyRate = ref.read(hourlyRateProvider);
    _controller.text = hourlyRate != null ? hourlyRate.toString() : "";
  }

  @override
  void initState() {
    super.initState();

    setText();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    void updateHourlyRate(String hourlyRate) {
      if (_formKey.currentState != null && _formKey.currentState!.validate()) {
        ref
            .read(hourlyRateProvider.notifier)
            .updateHourlyRate(int.parse(hourlyRate));
      }
    }

    return Form(
      key: _formKey,
      child: TextFormField(
        style: context.tt.bodyLarge,
        controller: _controller,
        keyboardType: TextInputType.numberWithOptions(),
        decoration: InputDecoration(
          prefixIconConstraints: BoxConstraints(
            minWidth: 0,
            maxWidth: AppSpacing.lSpacing * 1.8,
          ),
          prefixIcon: Padding(
            padding: const EdgeInsets.only(left: AppSpacing.mSpacing),
            child: AnimatedContainer(
              duration: AppStyles.animationsDuration,
              child: StandardIcon(
                icon: Icons.attach_money_rounded,
                color: _controller.text.isNotEmpty ? Colors.white : null,
              ),
            ),
          ),
          fillColor: AppColors.surface1,
          hint: Text("0.00", style: context.tt.labelLarge),
          errorStyle: context.tt.labelLarge!.copyWith(
            color: AppColors.accentDestructive,
          ),
        ),
        onChanged: (value) => setState(() {}),
        onFieldSubmitted: (value) => updateHourlyRate(value),
        onTapOutside: (_) => updateHourlyRate(_controller.text),
        validator: (value) {
          void resetField() {
            setState(() {
              setText();
            });
          }

          if (value != null && value.isNotEmpty) {
            try {
              final int rate = int.parse(value);
              if (rate > 0) {
                return null;
              } else {
                resetField();
                return context.tr('hourly_rate.validation.invalid_number');
              }
            } catch (e) {
              resetField();
              return context.tr('hourly_rate.validation.invalid_number');
            }
          }
          resetField();
          return context.tr('hourly_rate.validation.required');
        },
      ),
    );
  }
}
