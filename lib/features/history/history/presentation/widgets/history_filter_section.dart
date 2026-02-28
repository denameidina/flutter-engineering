import 'package:flutter/material.dart';
import 'package:morpheme_flutter_lite/core/components/atoms/atoms.dart';
import 'package:morpheme_flutter_lite/core/constants/constant_sizes.dart';
import 'package:morpheme_flutter_lite/core/extensions/date_time_extension.dart';
import 'package:morpheme_flutter_lite/core/themes/morpheme_colors/src/morpheme_color.dart';
import 'package:morpheme_flutter_lite/core/extensions/localization_extension.dart';
import 'package:morpheme_base/morpheme_base.dart';

import '../cubit/history_cubit.dart';

class HistoryFilterSection extends StatelessWidget {
  const HistoryFilterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedMonth = context.select(
      (HistoryCubit cubit) => cubit.state.selectedMonth,
    );
    final selectedYear = context.select(
      (HistoryCubit cubit) => cubit.state.selectedYear,
    );
    final selectedStatus = context.select(
      (HistoryCubit cubit) => cubit.state.selectedStatus,
    );

    String monthYearText = context.s.selectMonth;
    if (selectedMonth != null && selectedYear != null) {
      final date = DateTime(selectedYear, selectedMonth);
      monthYearText = date.toFormatDateTime('MMMM yyyy');
    }

    String statusText = context.s.allStatus;
    if (selectedStatus != null && selectedStatus.isNotEmpty) {
      if (selectedStatus == 'ON_TIME') {
        statusText = context.s.onTime;
      } else if (selectedStatus == 'LATE') {
        statusText = context.s.late;
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AtomText.bodyMediumBold(
              context.s.period,
              color: context.color.grey,
            ),
            AtomButton.text(
              text: context.s.resetFilter,
              isExpand: false,
              onPressed: () => context.read<HistoryCubit>().onResetFilter(),
            ),
          ],
        ),
        AtomSpacing.vertical8(),
        Row(
          spacing: ConstantSizes.s12,
          children: [
            Expanded(
              child: InkWell(
                onTap: () =>
                    context.read<HistoryCubit>().onMonthYearPickerTap(context),
                borderRadius: BorderRadius.circular(ConstantSizes.s16),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: ConstantSizes.s12,
                    vertical: ConstantSizes.s8,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(ConstantSizes.s16),
                    border: Border.all(color: context.color.primary),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.calendar_month,
                        color: context.color.primary,
                        size: ConstantSizes.s20,
                      ),
                      AtomSpacing.horizontal8(),
                      Expanded(
                        child: AtomText.bodyMedium(monthYearText, maxLines: 1),
                      ),
                      Icon(
                        Icons.keyboard_arrow_down,
                        color: context.color.grey,
                        size: ConstantSizes.s20,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: InkWell(
                onTap: () =>
                    context.read<HistoryCubit>().onStatusPickerTap(context),
                borderRadius: BorderRadius.circular(ConstantSizes.s16),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: ConstantSizes.s12,
                    vertical: ConstantSizes.s8,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(ConstantSizes.s16),
                    border: Border.all(color: context.color.primary),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: AtomText.bodyMedium(statusText, maxLines: 1),
                      ),
                      Icon(
                        Icons.keyboard_arrow_down,
                        color: context.color.grey,
                        size: ConstantSizes.s20,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
