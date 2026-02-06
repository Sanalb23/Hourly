import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:hourly/enums/entry_filter_type/entry_filter_type.dart';

class HiveUserRepository {
  final Box userBox;
  HiveUserRepository(this.userBox);

  EntryFilterType get selectedEntriesListFilter =>
      userBox.get("entryFilterType", defaultValue: EntryFilterType.allTime);

  Future<void> updateEntriesDateFilter(EntryFilterType value) async {
    await userBox.put("entryFilterType", value);
  }

  int? get hourlyRate => userBox.get("hourlyRate");

  Future<void> setHourlyRate(int value) async {
    await userBox.put("hourlyRate", value);
  }
}

final userDataRepo = Provider<HiveUserRepository>((ref) {
  final box = Hive.box("userData");
  return HiveUserRepository(box);
});
