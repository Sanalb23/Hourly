import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hourly/common/functions/date_functions.dart';
import 'package:hourly/enums/entry_filter_type/entry_filter_type.dart';
import 'package:hourly/models/time_entry.dart';
import 'package:hourly/providers/user_data/entries_date_filter_provider.dart';
import 'package:hourly/repositories/hive_entry_repository.dart';

class EntriesListNotifier extends Notifier<List<(int, TimeEntry)>> {
  @override
  List<(int, TimeEntry)> build() {
    final selectedFilter = ref.watch(entriesDateFilterProvider);
    return getEntries(selectedFilter);
  }

  void _updateEntries() {
    final filter = ref.read(entriesDateFilterProvider);
    state = getEntries(filter);
  }

  List<(int, TimeEntry)> getEntries(EntryFilterType filter) {
    List<(int, TimeEntry)> getEntryKeysByTimeRange(EntryFilterType filter) {
      final allEntries = ref.read(entriesRepo).loadEntries();

      List<(int, TimeEntry)> filterByNumberOfMonths(int months) {
        final now = DateTime.now();
        return allEntries
            .where((x) => DateFunctions.monthsBetween(x.$2.date, now) < months)
            .toList();
      }

      List<(int, TimeEntry)> filterByCurrentYear() {
        final currYear = DateTime.now().year;

        return allEntries.where((x) => x.$2.date.year == currYear).toList();
      }

      switch (filter) {
        case EntryFilterType.thisMonth:
          return filterByNumberOfMonths(1);
        case EntryFilterType.last3Months:
          return filterByNumberOfMonths(3);
        case EntryFilterType.yearToDate:
          return filterByCurrentYear();
        case EntryFilterType.allTime:
          return allEntries;
      }
    }

    final entriesFilteredByDate = getEntryKeysByTimeRange(filter);

    entriesFilteredByDate.sort((x, y) => y.$2.date.compareTo(x.$2.date));

    return entriesFilteredByDate;
  }

  Future<void> addEntry(TimeEntry entry) async {
    await ref.read(entriesRepo).addTimeEntry(entry);
    _updateEntries();
  }

  Future<void> removeEntry(int key) async {
    await ref.read(entriesRepo).removeTimeEntry(key);
    _updateEntries();
  }

  Future<void> updateEntry(int key, TimeEntry updated) async {
    await ref.read(entriesRepo).updateTimeEntry(key, updated);
    _updateEntries();
  }

  Future<void> clearAllEntries() async {
    await ref.read(entriesRepo).clearAllEntries();
    _updateEntries();
  }
}

final entriesListProvider =
    NotifierProvider<EntriesListNotifier, List<(int, TimeEntry)>>(() {
      return EntriesListNotifier();
    });
