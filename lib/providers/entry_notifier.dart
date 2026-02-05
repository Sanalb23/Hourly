import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:hourly/common/functions/date_functions.dart';
import 'package:hourly/enums/entry_filter_type/entry_filter_type.dart';
import 'package:hourly/models/time_entry.dart';
import 'package:hourly/providers/user_data_provider.dart';

class TimeEntriesNotifier extends Notifier<Set<int>> {
  final Box<TimeEntry> entriesBox;
  TimeEntriesNotifier(this.entriesBox);

  Set<int> getFilteredEntryKeys(EntryFilterType filter) {
    if (entriesBox.isEmpty) return {};

    Set<int> filterByNumberOfMonths(int months) {
      final now = DateTime.now();

      return entriesBox.keys.cast<int>().where((x) {
        final entry = entriesBox.get(x);

        return DateFunctions.monthsBetween(entry!.date, now) < months;
      }).toSet();
    }

    switch (filter) {
      case EntryFilterType.thisMonth:
        return filterByNumberOfMonths(1);
      case EntryFilterType.last3Months:
        return filterByNumberOfMonths(3);
      case EntryFilterType.yearToDate:
        return filterByNumberOfMonths(12);
      case EntryFilterType.allTime:
        return entriesBox.keys.cast<int>().toSet();
    }
  }

  void updateKeys() => state = getFilteredEntryKeys(
    ref.read(userDataProvider).selectedEntriesListFilter,
  );

  @override
  Set<int> build() {
    final filterType = ref.read(userDataProvider).selectedEntriesListFilter;
    return getFilteredEntryKeys(filterType);
  }

  Future<void> updateTimeEntry(int key, TimeEntry updated) async {
    await entriesBox.put(key, updated);
    state = getFilteredEntryKeys(
      ref.read(userDataProvider).selectedEntriesListFilter,
    );
  }

  Future<void> addTimeEntry(TimeEntry entry) async {
    await entriesBox.add(entry);
    updateKeys();
  }

  Future<void> removeTimeEntry(int key) async {
    await entriesBox.delete(key);
    updateKeys();
  }

  Future<void> clearAllEntries() async {
    await entriesBox.clear();
    updateKeys();
  }

  TimeEntry getTimeEntry(int key) {
    return entriesBox.get(key)!;
  }

  List<TimeEntry> getAllEntries() {
    if (entriesBox.isEmpty) return [];

    final filterType = ref.read(userDataProvider).selectedEntriesListFilter;

    final entries = getFilteredEntryKeys(
      filterType,
    ).map((x) => entriesBox.get(x)!).toList();

    entries.sort((a, b) => a.date.compareTo(b.date));

    return entries;
  }

  void filterEntriesByDate(EntryFilterType value) {
    ref.read(userDataProvider).setEntriesListFilter(value);
    updateKeys();
  }
}

final entriesProvider = NotifierProvider<TimeEntriesNotifier, Set<int>>(() {
  return TimeEntriesNotifier(Hive.box("timeEntriesBox"));
});
