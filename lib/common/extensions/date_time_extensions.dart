extension DateTimeExtensions on DateTime {
  String toShortDateString() {
    return "$day/$month/$year";
  }

  DateTime get date => DateTime(year, month, day, 0, 0, 0, 0, 0);
}
