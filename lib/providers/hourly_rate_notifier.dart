import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/adapters.dart';

class HourlyRateNotifier extends Notifier<int> {
  final Box userData;
  HourlyRateNotifier(this.userData);

  @override
  int build() {
    return userData.get("hourlyRate");
  }

  Future<void> updateHourlyRate(int value) async {
    if (value > 0) {
      await userData.put("hourlyRate", value);
      state = userData.get("hourlyRate");
    }
  }
}

final hourlyRateProvider = NotifierProvider<HourlyRateNotifier, int>(() {
  return HourlyRateNotifier(Hive.box('userData'));
});

/*
final hourlyRateProvider = StateNotifierProvider<HourlyRateNotifier, int>((
  ref,
) {
  return HourlyRateNotifier(Hive.box("userData"));
});
*/
