import 'package:hive_flutter/hive_flutter.dart';

part 'time_entry.g.dart';

@HiveType(typeId: 0)
class TimeEntry {
  @HiveField(0)
  double time;

  @HiveField(1)
  String? notes;

  @HiveField(2)
  DateTime date;

  TimeEntry({required this.time, required this.date, this.notes});

  TimeEntry copyWith({double? time, String? notes, DateTime? date}) {
    return TimeEntry(
      time: time ?? this.time,
      date: date ?? this.date,
      notes: notes ?? this.notes,
    );
  }
}
