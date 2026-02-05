import 'package:automatic_animated_list/automatic_animated_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hourly/common/styles/app_spacing.dart';
import 'package:hourly/models/time_entry.dart';
import 'package:hourly/providers/entry_notifier.dart';
import 'package:hourly/widgets/sections/records_section/time_entry_item.dart';

class RecordsList extends ConsumerWidget {
  const RecordsList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entryKeys = ref.watch(entriesProvider).toList();
    final List<TimeEntry> entryObjects = ref
        .read(entriesProvider.notifier)
        .getAllEntries();

    final List<TimeEntryItem> entries = [];
    for (var i = entryKeys.length - 1; i >= 0; i--) {
      entries.add(
        TimeEntryItem(
          entry: entryObjects[i],
          entryKey: entryKeys[i],
          key: Key(entryKeys[i].toString()),
        ),
      );
    }

    return AutomaticAnimatedList<TimeEntryItem>(
      items: entries,
      itemBuilder: (BuildContext context, item, Animation<double> animation) =>
          FadeTransition(
            key: Key(key.toString()),
            opacity: animation,
            child: SizeTransition(
              sizeFactor: CurvedAnimation(
                parent: animation,
                curve: Curves.easeOut,
                reverseCurve: Curves.easeIn,
              ),
              child: Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.mSpacing),
                child: item,
              ),
            ),
          ),
      keyingFunction: (key) => Key(key.toString()),
    );
  }
}
