import 'package:automatic_animated_list/automatic_animated_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hourly/common/styles/app_spacing.dart';
import 'package:hourly/models/time_entry.dart';
import 'package:hourly/providers/main_content/entries_list_provider.dart';
import 'package:hourly/widgets/sections/entries_section/time_entry_item.dart';

class EntriesList extends ConsumerWidget {
  const EntriesList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entries = ref.watch(entriesListProvider);

    return AutomaticAnimatedList<(int, TimeEntry)>(
      items: entries,
      keyingFunction: (key) => Key(key.$1.toString()),
      itemBuilder: (BuildContext context, item, Animation<double> animation) =>
          FadeTransition(
            key: Key(item.$1.toString()),
            opacity: animation,
            child: SizeTransition(
              sizeFactor: CurvedAnimation(
                parent: animation,
                curve: Curves.easeOut,
                reverseCurve: Curves.easeIn,
              ),
              child: Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.mSpacing),
                child: TimeEntryItem(entry: item),
              ),
            ),
          ),
    );
  }
}
