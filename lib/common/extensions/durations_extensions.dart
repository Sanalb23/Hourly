extension DurationsExtensions on Duration {
  String toHoursMinutesString() {
    final hours = inHours;
    final minutes = inMinutes.remainder(60);
    return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}';
  }

  double toHoursDecimal() {
    return inHours + (inMinutes.remainder(60) / 60);
  }
}
