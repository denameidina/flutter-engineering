import 'package:flutter/material.dart';
import 'package:morpheme_base/morpheme_base.dart';
import 'package:morpheme_flutter_lite/core/components/atoms/atoms.dart';
import 'package:morpheme_flutter_lite/core/constants/constant_radius.dart';
import 'package:morpheme_flutter_lite/core/constants/constant_sizes.dart';
import 'package:morpheme_flutter_lite/core/extensions/string_extensions.dart';
import 'package:morpheme_flutter_lite/core/extensions/localization_extension.dart';
import 'package:morpheme_flutter_lite/core/themes/morpheme_colors/src/morpheme_color.dart';
import 'package:morpheme_flutter_lite/features/home/home/presentation/bloc/attendance_today/attendance_today_bloc.dart';
import 'package:morpheme_flutter_lite/features/home/home/presentation/cubit/home_cubit.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AttendanceSection extends StatelessWidget {
  const AttendanceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final attendanceTodayState = context.watch<AttendanceTodayBloc>().state;

    final attendanceToday = context.select(
      (HomeCubit bloc) => bloc.state.attendanceToday,
    );

    String statusAttendance = context.s.notExpected;
    String textButton = context.s.checkInNow;
    if (attendanceToday?.isCheckOut ?? false) {
      statusAttendance = context.s.alreadyCheckedOut;
      textButton = context.s.youHaveCheckedOut;
    } else if (attendanceToday?.isCheckIn ?? false) {
      statusAttendance = context.s.alreadyCheckedIn;
      textButton = context.s.checkOutNow;
    }

    return Skeletonizer(
      enabled: attendanceTodayState.isLoading,
      child: Container(
        decoration: BoxDecoration(
          color: context.color.fillTextField,
          borderRadius: BorderRadius.circular(ConstantRadius.r12),
          border: Border.all(color: context.color.border),
        ),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(ConstantSizes.s16),
              child: Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  AtomText.bodyMediumBold(context.s.attendanceStatus),
                  AtomBadge.primary(text: statusAttendance),
                ],
              ),
            ),
            Divider(color: context.color.border, height: 1),
            Padding(
              padding: EdgeInsets.all(ConstantSizes.s16),
              child: Column(
                spacing: ConstantSizes.s16,
                children: [
                  IntrinsicHeight(
                    child: Row(
                      spacing: ConstantSizes.s16,
                      children: [
                        Expanded(
                          child: _StatusAttendance(
                            title: context.s.clockInTime,
                            time:
                                attendanceToday?.checkInTime.toLocalTime() ??
                                '--:--',
                            status:
                                attendanceToday?.checkInStatus.nullIfBlank ??
                                context.s.notExpected,
                          ),
                        ),
                        VerticalDivider(color: context.color.border, width: 1),
                        Expanded(
                          child: _StatusAttendance(
                            title: context.s.clockOutTime,
                            time:
                                attendanceToday?.checkOutTime.toLocalTime() ??
                                '--:--',
                            status:
                                attendanceToday?.checkOutStatus.nullIfBlank ??
                                context.s.notExpected,
                          ),
                        ),
                      ],
                    ),
                  ),
                  AtomButton.elevated(
                    isDisabled: attendanceToday?.isCheckOut ?? false,
                    text: textButton,
                    onPressed: () =>
                        context.read<HomeCubit>().onAttendancePressed(context),
                  ),
                  AtomText.bodySmall(
                    context.s.ensureInOfficeArea,
                    textAlign: .center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusAttendance extends StatelessWidget {
  const _StatusAttendance({
    required this.title,
    required this.time,
    required this.status,
  });

  final String title;
  final String time;
  final String status;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      spacing: ConstantSizes.s8,
      children: [
        Row(
          spacing: ConstantSizes.s8,
          children: [
            Icon(Icons.login, color: context.color.grey),
            Expanded(child: AtomText.bodyMediumBold(title)),
          ],
        ),
        AtomText.heading2(time),
        AtomText.bodySmall(status, color: context.color.grey),
      ],
    );
  }
}
