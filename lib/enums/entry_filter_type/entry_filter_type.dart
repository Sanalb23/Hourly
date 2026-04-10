import 'package:hive_flutter/adapters.dart';

part 'entry_filter_type.g.dart';

@HiveType(typeId: 1)
enum EntryFilterType {
  @HiveField(0)
  thisMonth,
  @HiveField(1)
  last3Months,
  @HiveField(2)
  yearToDate,
  @HiveField(3)
  allTime,
  @HiveField(4)
  byMonth,
}
