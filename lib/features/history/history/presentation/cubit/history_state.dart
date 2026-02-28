part of 'history_cubit.dart';

class HistoryStateCubit extends Equatable {
  const HistoryStateCubit({
    this.attendanceHistory,
    this.selectedMonth,
    this.selectedYear,
    this.selectedStatus,
  });

  final AttendanceHistoryEntity? attendanceHistory;
  final int? selectedMonth;
  final int? selectedYear;
  final String? selectedStatus;

  HistoryStateCubit copyWith({
    AttendanceHistoryEntity? attendanceHistory,
    int? selectedMonth,
    int? selectedYear,
    String? selectedStatus,
  }) {
    return HistoryStateCubit(
      attendanceHistory: attendanceHistory ?? this.attendanceHistory,
      selectedMonth: selectedMonth ?? this.selectedMonth,
      selectedYear: selectedYear ?? this.selectedYear,
      selectedStatus: selectedStatus ?? this.selectedStatus,
    );
  }

  @override
  List<Object?> get props => [
    attendanceHistory,
    selectedMonth,
    selectedYear,
    selectedStatus,
  ];
}
