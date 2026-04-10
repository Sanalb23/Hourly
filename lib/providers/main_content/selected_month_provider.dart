import 'package:flutter_riverpod/flutter_riverpod.dart';

typedef DateRange = (int year, int month);

final selectedMonthProvider =
    NotifierProvider.autoDispose<SelectedMonthNotifier, DateRange>(
      SelectedMonthNotifier.new,
    );

class SelectedMonthNotifier extends Notifier<DateRange> {
  @override
  DateRange build() => (DateTime.now().year, DateTime.now().month);

  void updateSelectedMonth(int year, int month) => state = (year, month);
}
