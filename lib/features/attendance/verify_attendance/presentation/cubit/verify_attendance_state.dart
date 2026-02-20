part of 'verify_attendance_cubit.dart';

class VerifyAttendanceStateCubit extends Equatable {
  const VerifyAttendanceStateCubit({
    this.position,
    this.radiusInMeter,
    this.attendanceToday,
    this.detailCompany,
    this.selfieUrl,
    this.isValidateAttendance = false,
  });

  final Position? position;
  final int? radiusInMeter;
  final DataAttendanceToday? attendanceToday;
  final DataDetailCompany? detailCompany;
  final String? selfieUrl;
  final bool isValidateAttendance;

  VerifyAttendanceStateCubit copyWith({
    Position? position,
    int? radiusInMeter,
    DataAttendanceToday? attendanceToday,
    DataDetailCompany? detailCompany,
    String? selfieUrl,
    bool? isValidateAttendance,
  }) {
    return VerifyAttendanceStateCubit(
      position: position ?? this.position,
      radiusInMeter: radiusInMeter ?? this.radiusInMeter,
      attendanceToday: attendanceToday ?? this.attendanceToday,
      detailCompany: detailCompany ?? this.detailCompany,
      selfieUrl: selfieUrl ?? this.selfieUrl,
      isValidateAttendance: isValidateAttendance ?? this.isValidateAttendance,
    );
  }

  @override
  List<Object?> get props => [
    position,
    radiusInMeter,
    attendanceToday,
    detailCompany,
    selfieUrl,
    isValidateAttendance,
  ];
}
