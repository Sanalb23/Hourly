import 'package:animated_text_lerp/animated_text_lerp.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hourly/common/app_icons/small_icon.dart';
import 'package:hourly/common/extensions/theme_extensions.dart';
import 'package:hourly/common/functions/copy_to_clipboard.dart';
import 'package:hourly/common/styles/app_colors.dart';
import 'package:hourly/common/styles/app_spacing.dart';
import 'package:hourly/common/styles/app_styles.dart';
import 'package:hourly/providers/main_content/total_earnings_provider.dart';
import 'package:hourly/widgets/sections/stats_section/stats_container.dart';

class TotalEarningsPanel extends StatelessWidget {
  const TotalEarningsPanel({super.key});
  @override
  Widget build(BuildContext context) {
    return StatsContainer(
      content: _EarningsText(),
      title: context.tr('stats.earnings'),
      icon: Icons.wallet_rounded,
      color: AppColors.accentPrimary,
      actions: [_CopyToClipboardButton()],
    );
  }
}

class _CopyToClipboardButton extends ConsumerWidget {
  const _CopyToClipboardButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return IconButton(
      onPressed: () {
        copyToClipboard(ref.read(totalEarningsProvider).toString());
      },
      icon: const SmallIcon(icon: Icons.copy),
    );
  }
}

class _EarningsText extends ConsumerStatefulWidget {
  const _EarningsText();
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _EarningsTextState();
}

class _EarningsTextState extends ConsumerState<_EarningsText>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationsController;
  late int lastValue;

  @override
  void initState() {
    super.initState();

    _animationsController = AnimationController(
      vsync: this,
      duration: 1.seconds,
    );
    lastValue = ref.read(totalEarningsProvider);
  }

  @override
  void dispose() {
    _animationsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentValue = ref.watch(totalEarningsProvider);

    String animatedText = "";
    Color animatedTextColor = Colors.green;

    if (currentValue != lastValue) {
      final valueDiff = currentValue - lastValue;

      if (currentValue > lastValue) {
        animatedText = "+\$$valueDiff";

        _animationsController.forward(from: 0);
      }

      lastValue = currentValue;
    }

    return Stack(
      children: [
        AnimatedNumberText(
          currentValue,
          duration: AppStyles.numbersAnimationsDuration,
          style: context.tt.displayMedium!.copyWith(color: AppColors.surface2),
          formatter: (value) => "\$$value",
        ),
        Positioned.fill(
          right: AppSpacing.sSpacing,
          child:
              Align(
                    alignment: Alignment.topRight,
                    child: Text(
                      animatedText,
                      style: context.tt.labelLarge!.copyWith(
                        color: animatedTextColor,
                        overflow: TextOverflow.visible,
                        fontSize: 15,
                      ),
                      softWrap: false,
                    ),
                  )
                  .animate(controller: _animationsController)
                  .fadeIn(duration: AppStyles.animationsDuration)
                  .moveY(begin: 0, end: -35, duration: 1.2.seconds)
                  .fadeOut(delay: 0.5.seconds, duration: 0.5.seconds),
        ),
      ],
    );
  }
}
