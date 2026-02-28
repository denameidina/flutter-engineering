import 'package:morpheme_flutter_lite/features/history/history/presentation/bloc/attendance_history/attendance_history_bloc.dart';
import 'package:morpheme_flutter_lite/features/history/history/domain/entities/attendance_history_entity.dart';
import 'package:morpheme_flutter_lite/features/history/history/data/models/body/attendance_history_body.dart';
import 'package:morpheme_flutter_lite/core/extensions/morpheme_failure_extension.dart';
import 'package:morpheme_flutter_lite/core/extensions/localization_extension.dart';
import 'package:morpheme_flutter_lite/core/extensions/build_context_extension.dart';
import 'package:morpheme_base/morpheme_base.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../widgets/bottom_sheet/month_year_picker_bottom_sheet.dart';
import '../widgets/bottom_sheet/status_picker_bottom_sheet.dart';

part 'history_state.dart';

class HistoryCubit extends MorphemeCubit<HistoryStateCubit> {
  HistoryCubit({required this.attendanceHistoryBloc})
    : super(const HistoryStateCubit());

  final AttendanceHistoryBloc attendanceHistoryBloc;

  @override
  void initState(BuildContext context) {
    super.initState(context);
    final now = DateTime.now();
    emit(state.copyWith(selectedMonth: now.month, selectedYear: now.year));
    fetchAttendanceHistory();
  }

  @override
  void dispose() {
    attendanceHistoryBloc.close();
    super.dispose();
  }

  @override
  List<BlocProvider> blocProviders(BuildContext context) => [
    BlocProvider<AttendanceHistoryBloc>.value(value: attendanceHistoryBloc),
  ];
  @override
  List<BlocListener> blocListeners(BuildContext context) => [
    BlocListener<AttendanceHistoryBloc, AttendanceHistoryState>(
      listener: listenerAttendanceHistoryBloc,
    ),
  ];
  void onResetFilter() {
    final now = DateTime.now();
    _onChangeFilter(month: now.month, year: now.year, status: '');
  }

  void onMonthYearPickerTap(BuildContext context) async {
    int selectedMonth = state.selectedMonth ?? DateTime.now().month;
    int selectedYear = state.selectedYear ?? DateTime.now().year;

    final result = await context.showMyBottomSheet<Map<String, int>>(
      title: context.s.selectPeriod,
      child: MonthYearPickerBottomSheet(
        initialMonth: selectedMonth,
        initialYear: selectedYear,
      ),
    );

    if (result != null) {
      _onChangeFilter(month: result['month'], year: result['year']);
    }
  }

  void onStatusPickerTap(BuildContext context) async {
    String? selectedStatus = state.selectedStatus;

    final result = await context.showMyBottomSheet<String>(
      title: context.s.selectStatus,
      child: StatusPickerBottomSheet(initialStatus: selectedStatus),
    );

    if (result != null) {
      _onChangeFilter(status: result);
    }
  }

  void _onChangeFilter({int? month, int? year, String? status}) {
    emit(
      state.copyWith(
        selectedMonth: month,
        selectedYear: year,
        selectedStatus: status,
      ),
    );
    fetchAttendanceHistory();
  }

  void fetchAttendanceHistory() {
    attendanceHistoryBloc.add(
      FetchAttendanceHistory(
        AttendanceHistoryBody(
          month: state.selectedMonth,
          year: state.selectedYear,
          status: state.selectedStatus,
        ),
      ),
    );
  }

  void listenerAttendanceHistoryBloc(
    BuildContext context,
    AttendanceHistoryState state,
  ) {
    state.when(
      onFailed: (state) {
        state.failure.showSnackbar(context);
      },
      onSuccess: (state) {
        emit(this.state.copyWith(attendanceHistory: state.data));
      },
    );
  }
}
