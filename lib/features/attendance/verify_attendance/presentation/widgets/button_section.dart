import 'package:flutter/material.dart';
import 'package:morpheme_base/morpheme_base.dart';
import 'package:morpheme_flutter_lite/core/components/atoms/atom_button.dart';
import 'package:morpheme_flutter_lite/core/constants/constant_sizes.dart';
import 'package:morpheme_flutter_lite/core/themes/morpheme_colors/src/morpheme_color.dart';
import 'package:morpheme_flutter_lite/core/extensions/localization_extension.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/presentation/bloc/attendance_today/attendance_today_bloc.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/presentation/cubit/verify_attendance_cubit.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ButtonSection extends StatelessWidget {
  const ButtonSection({super.key});

  @override
  Widget build(BuildContext context) {
    final attendanceTodayState = context.watch<AttendanceTodayBloc>().state;

    final attendanceToday = context.select(
      (VerifyAttendanceCubit bloc) => bloc.state.attendanceToday,
    );
    final isValidateAttendance = context.select(
      (VerifyAttendanceCubit bloc) => bloc.state.isValidateAttendance,
    );

    String textButton = context.s.checkInNow;
    if (attendanceToday?.isCheckIn ?? false) {
      textButton = context.s.checkOutNow;
    }

    return Skeletonizer(
      enabled: attendanceTodayState.isLoading,
      child: SafeArea(
        top: false,
        child: Container(
          padding: const EdgeInsets.all(ConstantSizes.s16),
          decoration: BoxDecoration(
            color: context.color.background,
            border: Border(top: BorderSide(color: context.color.border)),
          ),
          child: AtomButton.elevated(
            isDisabled: !isValidateAttendance,
            text: textButton,
            onPressed: () => context
                .read<VerifyAttendanceCubit>()
                .onCheckInOrCheckOutPressed(context),
          ),
        ),
      ),
    );
  }
}
