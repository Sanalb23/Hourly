import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:hourly/enums/entry_filter_type/entry_filter_type.dart';

class UserDataProvider {
  final Box userBox;
  UserDataProvider(this.userBox);

  EntryFilterType get selectedEntriesListFilter =>
      userBox.get("entryFilterType", defaultValue: EntryFilterType.allTime);

  Future<void> setEntriesListFilter(EntryFilterType value) async {
    await userBox.put("entryFilterType", value);
  }

  int get hourlyRate => userBox.get("hourlyRate", defaultValue: 0);

  Future<void> setHourlyRate(int value) async {
    userBox.put("hourlyRate", value);
  }
}

final userDataProvider = Provider<UserDataProvider>((ref) {
  final box = Hive.box("userData");
  return UserDataProvider(box);
});
