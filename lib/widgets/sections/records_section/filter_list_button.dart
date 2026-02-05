import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hourly/common/app_icons/standard_icon.dart';
import 'package:hourly/common/extensions/theme_extensions.dart';
import 'package:hourly/common/styles/app_colors.dart';
import 'package:hourly/common/styles/app_spacing.dart';
import 'package:hourly/enums/entry_filter_type/entry_filter_type.dart';
import 'package:hourly/providers/entry_notifier.dart';
import 'package:hourly/providers/user_data_provider.dart';

class FilterListButton extends ConsumerStatefulWidget {
  const FilterListButton({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _FilterListButtonState();
}

class _FilterListButtonState extends ConsumerState<FilterListButton> {
  late EntryFilterType selectedFilter = ref
      .read(userDataProvider)
      .selectedEntriesListFilter;

  void setFilter(EntryFilterType filter) => setState(() {
    ref.read(entriesProvider.notifier).filterEntriesByDate(filter);
    selectedFilter = filter;
  });

  Text label(String text) => Text(
    text,
    style: context.tt.labelLarge!.copyWith(color: AppColors.textPrimary),
  );

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        PopupMenuButton(
          icon: Row(
            spacing: AppSpacing.sSpacing,
            children: [
              const StandardIcon(icon: Icons.filter_list_rounded),
              Text(
                _selectedFilterText(selectedFilter),
                style: context.tt.labelLarge,
              ),
            ],
          ),
          tooltip: "Filter by date",
          initialValue: selectedFilter,
          color: AppColors.surface1,
          itemBuilder: (context) => <PopupMenuItem<EntryFilterType>>[
            PopupMenuItem<EntryFilterType>(
              value: EntryFilterType.thisMonth,
              onTap: () => setFilter(EntryFilterType.thisMonth),
              child: label("This month"),
            ),
            PopupMenuItem<EntryFilterType>(
              value: EntryFilterType.last3Months,
              onTap: () => setFilter(EntryFilterType.last3Months),
              child: label("Last 3 months"),
            ),
            PopupMenuItem<EntryFilterType>(
              value: EntryFilterType.yearToDate,
              onTap: () => setFilter(EntryFilterType.yearToDate),
              child: label("Year to date"),
            ),
            PopupMenuItem<EntryFilterType>(
              value: EntryFilterType.allTime,
              onTap: () => setFilter(EntryFilterType.allTime),
              child: label("All time"),
            ),
          ],
        ),
      ],
    );
  }
}

String _selectedFilterText(EntryFilterType value) {
  switch (value) {
    case EntryFilterType.thisMonth:
      return "This month";
    case EntryFilterType.last3Months:
      return "Last 3 months";
    case EntryFilterType.yearToDate:
      return "Year to date";
    case EntryFilterType.allTime:
      return "All time";
  }
}
