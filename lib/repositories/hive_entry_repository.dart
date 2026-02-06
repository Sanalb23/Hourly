import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:hourly/models/time_entry.dart';

class HiveEntryRepository {
  final Box<TimeEntry> entriesBox;
  HiveEntryRepository(this.entriesBox);

  Future<void> updateTimeEntry(int key, TimeEntry updated) async {
    await entriesBox.put(key, updated);
  }

  Future<void> addTimeEntry(TimeEntry entry) async {
    await entriesBox.add(entry);
  }

  Future<void> removeTimeEntry(int key) async {
    await entriesBox.delete(key);
  }

  Future<void> clearAllEntries() async {
    await entriesBox.clear();
  }

  TimeEntry getTimeEntry(int key) {
    return entriesBox.get(key)!;
  }

  List<(int, TimeEntry)> loadEntries() {
    if (entriesBox.isEmpty) return [];

    final entryKey = entriesBox.keys
        .cast<int>()
        .map((k) => (k, entriesBox.get(k)!))
        .toList();

    entryKey.sort((a, b) => a.$2.date.compareTo(b.$2.date));

    return entryKey;
  }
}

final entriesRepo = Provider<HiveEntryRepository>((ref) {
  final box = Hive.box<TimeEntry>("timeEntriesBox");
  return HiveEntryRepository(box);
});
