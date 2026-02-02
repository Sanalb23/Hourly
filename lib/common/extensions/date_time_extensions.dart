extension DateTimeExtensions on DateTime {
  String toShortDateString() {
    return "$day/$month/$year";
  }

  String toShortTimeString() {
    return "${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}";
  }

  DateTime get date => DateTime(year, month, day, 0, 0, 0, 0, 0);
}
