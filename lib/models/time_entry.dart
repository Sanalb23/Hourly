import 'package:hive_flutter/hive_flutter.dart';

part 'time_entry.g.dart';

@HiveType(typeId: 0)
class TimeEntry {
  @HiveField(0)
  DateTime date;

  @HiveField(1)
  int hours;

  @HiveField(2)
  int minutes;

  TimeEntry({required this.date, required this.hours, required this.minutes});

  Duration get duration => Duration(hours: hours, minutes: minutes);

  TimeEntry copyWith({DateTime? date, Duration? duration}) {
    return TimeEntry(
      date: date ?? this.date,
      hours: duration != null ? duration.inHours : hours,
      minutes: duration != null ? duration.inMinutes.remainder(60) : minutes,
    );
  }
}
