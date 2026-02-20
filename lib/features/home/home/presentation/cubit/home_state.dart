part of 'home_cubit.dart';

class HomeStateCubit extends Equatable {
  const HomeStateCubit({this.dateTime, this.address, this.attendanceToday});

  final DateTime? dateTime;
  final String? address;
  final DataAttendanceToday? attendanceToday;

  HomeStateCubit copyWith({
    DateTime? dateTime,
    String? address,
    DataAttendanceToday? attendanceToday,
  }) {
    return HomeStateCubit(
      dateTime: dateTime ?? this.dateTime,
      address: address ?? this.address,
      attendanceToday: attendanceToday ?? this.attendanceToday,
    );
  }

  @override
  List<Object?> get props => [dateTime, address, attendanceToday];
}
