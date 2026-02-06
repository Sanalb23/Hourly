import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hourly/providers/main_content/entries_list_provider.dart';

final totalTimeProvider = Provider<Duration>((ref) {
  final entries = ref.watch(entriesListProvider);

  final totalTime = entries.fold<Duration>(
    Duration.zero,
    (prev, x) => prev + x.$2.duration,
  );

  return totalTime;
});
