import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hourly/common/app_icons/standard_icon.dart';
import 'package:hourly/common/extensions/theme_extensions.dart';
import 'package:hourly/common/styles/app_colors.dart';
import 'package:hourly/common/styles/app_spacing.dart';
import 'package:hourly/enums/entry_filter_type/entry_filter_type.dart';
import 'package:hourly/providers/main_content/selected_month_provider.dart';
import 'package:hourly/providers/user_data/entries_date_filter_provider.dart';
import 'package:year_month_picker/year_month_picker.dart';

class FilterListButton extends ConsumerWidget {
  const FilterListButton({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedFilter = ref.watch(entriesDateFilterProvider);

    void setFilter(EntryFilterType filter) => ref
        .read(entriesDateFilterProvider.notifier)
        .updateEntriesDateFilter(filter);

    Text label(String text) => Text(
      text,
      style: context.tt.labelLarge!.copyWith(color: AppColors.textPrimary),
    );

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
        case EntryFilterType.byMonth:
          final selectedMonth = ref.watch(selectedMonthProvider);

          final months = [
            "Jan",
            "Feb",
            "Mar",
            "Apr",
            "May",
            "Jun",
            "Jul",
            "Aug",
            "Sep",
            "Oct",
            "Nov",
            "Dec",
          ];

          return "${months[selectedMonth.$2 - 1]} ${selectedMonth.$1}";
      }
    }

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
            PopupMenuItem<EntryFilterType>(
              value: EntryFilterType.byMonth,
              onTap: () =>
                  showYearMonthPickerDialog(
                    backgroundColor: AppColors.surface1,
                    context: context,
                    lastYear: 2100,
                    firstYear: 2000,
                  ).then((value) {
                    if (value != null) {
                      setFilter(EntryFilterType.byMonth);
                      ref
                          .read(selectedMonthProvider.notifier)
                          .updateSelectedMonth(value.year, value.month);
                    }
                  }),
              child: label("Select month"),
            ),
          ],
        ),
      ],
    );
  }
}
