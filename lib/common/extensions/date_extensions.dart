extension DateExtensions on DateTime {
  String toShortDateString() {
    final days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];

    final months = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec",
    ];

    final dayText = days[weekday - 1];

    final monthText = months[month - 1];

    return "$dayText, $day $monthText $year";
  }
}
