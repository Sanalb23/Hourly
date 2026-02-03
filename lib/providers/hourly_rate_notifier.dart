import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/adapters.dart';

class HourlyRateNotifier extends Notifier<int> {
  final Box userData;
  HourlyRateNotifier(this.userData);

  @override
  int build() {
    return userData.get("hourlyRate", defaultValue: 0);
  }

  Future<void> updateHourlyRate(int value) async {
    if (value < 0) return;

    await userData.put("hourlyRate", value);
    state = value;
  }

  int getHourlyRate() {
    return userData.get("hourlyRate", defaultValue: 0);
  }
}

final hourlyRateProvider = NotifierProvider<HourlyRateNotifier, int>(() {
  return HourlyRateNotifier(Hive.box('userData'));
});
