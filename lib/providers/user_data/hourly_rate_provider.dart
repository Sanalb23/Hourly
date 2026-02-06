import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hourly/repositories/hive_user_repository.dart';

class HourlyRateNotifier extends Notifier<int?> {
  HourlyRateNotifier();

  @override
  int? build() {
    final value = ref.read(userDataRepo).hourlyRate;
    return value;
  }

  void updateHourlyRate(int value) {
    ref.read(userDataRepo).setHourlyRate(value);
    state = value;
  }
}

final hourlyRateProvider = NotifierProvider<HourlyRateNotifier, int?>(() {
  return HourlyRateNotifier();
});
