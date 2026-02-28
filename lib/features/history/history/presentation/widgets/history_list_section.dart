import 'package:flutter/material.dart';
import 'package:morpheme_base/morpheme_base.dart';
import 'package:morpheme_flutter_lite/core/components/atoms/atoms.dart';
import 'package:morpheme_flutter_lite/core/constants/constant_sizes.dart';
import 'package:morpheme_flutter_lite/core/extensions/date_time_extension.dart';
import 'package:morpheme_flutter_lite/core/themes/morpheme_colors/src/morpheme_color.dart';
import 'package:morpheme_flutter_lite/core/extensions/localization_extension.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../bloc/attendance_history/attendance_history_bloc.dart';
import '../cubit/history_cubit.dart';

class HistoryListSection extends StatelessWidget {
  const HistoryListSection({super.key});

  @override
  Widget build(BuildContext context) {
    final blocState = context.watch<AttendanceHistoryBloc>().state;
    final historyData = context.select(
      (HistoryCubit cubit) => cubit.state.attendanceHistory?.data,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AtomText.bodyMediumBold(context.s.attendanceList),
        AtomSpacing.vertical16(),
        Skeletonizer(
          enabled: blocState.isLoading,
          child: historyData == null || historyData.isEmpty
              ? Center(child: AtomText.bodyMedium(context.s.noHistory))
              : ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: historyData.length,
                  separatorBuilder: (context, index) =>
                      AtomSpacing.vertical12(),
                  itemBuilder: (context, index) {
                    final item = historyData[index];
                    final dateText =
                        item.date?.toFormatDateTime('EEEE, d MMMM') ??
                        'Unknown Date';

                    _StatusType type;
                    String statusTxt = item.status ?? '';
                    if (statusTxt.toUpperCase() == 'ON_TIME') {
                      type = _StatusType.success;
                      statusTxt = context.s.onTime;
                    } else if (statusTxt.toUpperCase() == 'LATE') {
                      type = _StatusType.error;
                      statusTxt = context.s.late;
                    } else {
                      type = _StatusType.pending;
                    }

                    return _DynamicHistoryCard(
                      date: dateText,
                      shiftTime: 'Shift Pagi • 08:00 - 17:00', // Static for now
                      statusText: statusTxt,
                      statusType: type,
                      checkInTime: item.checkInTime ?? '--:--',
                      checkOutTime: item.checkOutTime ?? '--:--',
                    );
                  },
                ),
        ),
        AtomSpacing.vertical24(),
        if (blocState is AttendanceHistoryLoading)
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: ConstantSizes.s16,
                vertical: ConstantSizes.s8,
              ),
              decoration: BoxDecoration(
                color: context.color.fillTextField,
                borderRadius: BorderRadius.circular(ConstantSizes.s16),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: ConstantSizes.s16,
                    height: ConstantSizes.s16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: context.color.primary,
                    ),
                  ),
                  AtomSpacing.horizontal8(),
                  AtomText.bodySmall(
                    context.s.loadingData,
                    color: context.color.grey,
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

enum _StatusType { success, warning, error, pending }

class _DynamicHistoryCard extends StatelessWidget {
  const _DynamicHistoryCard({
    required this.date,
    required this.shiftTime,
    required this.statusText,
    required this.statusType,
    required this.checkInTime,
    required this.checkOutTime,
  });

  final String date;
  final String shiftTime;
  final String statusText;
  final _StatusType statusType;
  final String checkInTime;
  final String checkOutTime;

  @override
  Widget build(BuildContext context) {
    IconData iconData;
    Color iconColor;
    Color iconBgColor;
    Widget statusBadge;

    switch (statusType) {
      case _StatusType.success:
        iconData = Icons.check_circle;
        iconColor = context.color.success;
        iconBgColor = context.color.success.withValues(alpha: 0.1);
        statusBadge = AtomBadge.success(text: statusText);
        break;
      case _StatusType.error:
        iconData = Icons.schedule; // Red clock
        iconColor = context.color.error;
        iconBgColor = context.color.error.withValues(alpha: 0.1);
        statusBadge = AtomBadge.error(text: statusText);
        break;
      case _StatusType.pending:
        iconData = Icons.hourglass_bottom;
        iconColor = context.color.warning;
        iconBgColor = context.color.warning.withValues(alpha: 0.1);
        statusBadge = AtomBadge.warning(text: statusText);
        break;
      case _StatusType.warning:
        iconData = Icons.warning_amber_rounded;
        iconColor = context.color.warning;
        iconBgColor = context.color.warning.withValues(alpha: 0.1);
        statusBadge = AtomBadge.warning(text: statusText);
        break;
    }

    return Container(
      padding: const EdgeInsets.all(ConstantSizes.s16),
      decoration: BoxDecoration(
        color: context.color.fillTextField,
        borderRadius: BorderRadius.circular(ConstantSizes.s12),
        border: Border.all(color: context.color.border),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(ConstantSizes.s8),
                decoration: BoxDecoration(
                  color: iconBgColor,
                  borderRadius: BorderRadius.circular(ConstantSizes.s8),
                ),
                child: Icon(iconData, color: iconColor),
              ),
              AtomSpacing.horizontal12(),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AtomText.bodyMedium(date),
                    AtomSpacing.vertical4(),
                    AtomText.bodySmall(shiftTime, color: context.color.grey),
                  ],
                ),
              ),
              statusBadge,
            ],
          ),
          AtomSpacing.vertical12(),
          Divider(color: context.color.border, height: 1),
          AtomSpacing.vertical12(),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AtomText.bodySmall(
                      context.s.clockIn,
                      color: context.color.grey,
                    ),
                    AtomSpacing.vertical4(),
                    AtomText.bodyLargeSemiBold(checkInTime),
                  ],
                ),
              ),
              Container(width: 1, height: 40, color: context.color.border),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    AtomText.bodySmall(
                      context.s.clockOut,
                      color: context.color.grey,
                    ),
                    AtomSpacing.vertical4(),
                    AtomText.bodyLargeSemiBold(checkOutTime),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
