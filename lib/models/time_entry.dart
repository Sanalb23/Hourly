import 'package:hive_flutter/hive_flutter.dart';

part 'time_entry.g.dart';

@HiveType(typeId: 0)
class TimeEntry {
 @HiveField(0)
  DateTime dateTime;

  TimeEntry({required this.dateTime});

  TimeEntry copyWith({DateTime? dateTime}) {
    return TimeEntry(
      dateTime: dateTime ?? this.dateTime,
    );
  }
}
