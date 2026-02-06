import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hourly/enums/entry_filter_type/entry_filter_type.dart';
import 'package:hourly/repositories/hive_user_repository.dart';

class EntriesDateFilterNotifier extends Notifier<EntryFilterType> {
  @override
  EntryFilterType build() {
    final value = ref.read(userDataRepo).selectedEntriesListFilter;
    return value;
  }

  Future<void> updateEntriesDateFilter(EntryFilterType value) async {
    await ref.read(userDataRepo).updateEntriesDateFilter(value);
    state = value;
  }
}

final entriesDateFilterProvider =
    NotifierProvider<EntriesDateFilterNotifier, EntryFilterType>(() {
      return EntriesDateFilterNotifier();
    });
