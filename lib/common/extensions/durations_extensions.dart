extension DurationsExtensions on Duration {
  double toHoursDecimal() {
    return inHours + (inMinutes.remainder(60) / 60);
  }
}
