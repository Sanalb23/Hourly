import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hourly/providers/main_content/total_time_provider.dart';
import 'package:hourly/widgets/sections/stats_section/stats_container.dart';
import 'package:hourly/widgets/time_text.dart';

class TotalTimePanel extends ConsumerWidget {
  const TotalTimePanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final totalTime = ref.watch(totalTimeProvider);

    return StatsContainer(
      content: TimeText(totalTime: totalTime),

      title: context.tr('stats.total_time'),
      icon: Icons.access_time_rounded,
    );
  }
}
