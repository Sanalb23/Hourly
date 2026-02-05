import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:hourly/models/time_entry.dart';

class TimeEntriesNotifier extends Notifier<Set<int>> {
  final Box<TimeEntry> entriesBox;
  TimeEntriesNotifier(this.entriesBox);

  @override
  Set<int> build() {
    return entriesBox.keys.cast<int>().toSet();
  }

  Future<void> updateTimeEntry(int key, TimeEntry updated) async {
    await entriesBox.put(key, updated);
    state = {...entriesBox.keys.cast<int>()};
  }

  Future<void> addTimeEntry(TimeEntry entry) async {
    await entriesBox.add(entry);
    state = {...entriesBox.keys.cast<int>()};
  }

  Future<void> removeTimeEntry(int key) async {
    await entriesBox.delete(key);
    state = {...entriesBox.keys.cast<int>()};
  }

  Future<void> clearAllEntries() async {
    await entriesBox.clear();
    state = {};
  }

  TimeEntry getTimeEntry(int key) {
    return entriesBox.get(key)!;
  }

  List<TimeEntry> getAllEntries() {
    return entriesBox.values.toList();
  }
}

final entriesProvider = NotifierProvider<TimeEntriesNotifier, Set<int>>(() {
  return TimeEntriesNotifier(Hive.box("timeEntriesBox"));
});
