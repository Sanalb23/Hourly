import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hourly/common/extensions/durations_extensions.dart';
import 'package:hourly/providers/main_content/entries_list_provider.dart';
import 'package:hourly/providers/user_data/hourly_rate_provider.dart';

final totalEarningsProvider = Provider<int>((ref) {
  final entries = ref.watch(entriesListProvider);
  final hourlyRate = ref.watch(hourlyRateProvider) ?? 0;

  final totalEarnings = entries.fold<double>(
    0.0,
    (previousValue, element) =>
        previousValue + element.$2.duration.toHoursDecimal() * hourlyRate,
  );

  return totalEarnings.round();
});
