import 'package:flutter_riverpod/legacy.dart';
import 'package:hive_flutter/adapters.dart';

class HourlyRateNotifier extends StateNotifier<int> {
  final Box userData;
  HourlyRateNotifier(this.userData)
    : super(userData.get("hourlyRate", defaultValue: 0));

  Future<void> updateHourlyRate(int value) async {
    if (value > 0) {
      await userData.put("hourlyRate", value);
      state = userData.get("hourlyRate");
    }
  }
}

final hourlyRateProvider = StateNotifierProvider<HourlyRateNotifier, int>((
  ref,
) {
  return HourlyRateNotifier(Hive.box("userData"));
});
