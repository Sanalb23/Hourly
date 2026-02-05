import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hourly/providers/user_data_provider.dart';

class HourlyRateNotifier extends Notifier<int> {
  HourlyRateNotifier();

  @override
  int build() {
    final value = ref.watch(userDataProvider).hourlyRate;
    return value;
  }

  int get hourlyRate => ref.read(userDataProvider).hourlyRate;

  void updateHourlyRate(int value) {
    if (value < 0) return;

    ref.read(userDataProvider).setHourlyRate(value);
    state = value;
  }
}

final hourlyRateProvider = NotifierProvider<HourlyRateNotifier, int>(() {
  return HourlyRateNotifier();
});
