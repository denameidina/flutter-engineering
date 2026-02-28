import 'package:equatable/equatable.dart';

class AttendanceTodayEntity extends Equatable {
  const AttendanceTodayEntity({this.data, this.meta});

  factory AttendanceTodayEntity.dummy() => AttendanceTodayEntity(
    data: DataAttendanceToday.dummy(),
    meta: MetaAttendanceToday.dummy(),
  );

  final DataAttendanceToday? data;
  final MetaAttendanceToday? meta;

  AttendanceTodayEntity copyWith({
    DataAttendanceToday? data,
    MetaAttendanceToday? meta,
  }) {
    return AttendanceTodayEntity(
      data: data ?? this.data,
      meta: meta ?? this.meta,
    );
  }

  @override
  List<Object?> get props => [data, meta];
}

class DataAttendanceToday extends Equatable {
  const DataAttendanceToday({
    this.checkInStatus,
    this.checkInTime,
    this.checkOutStatus,
    this.checkOutTime,
    this.isCheckIn,
    this.isCheckOut,
  });

  factory DataAttendanceToday.dummy() => DataAttendanceToday(
    checkInStatus: 'string',
    checkInTime: 'string',
    checkOutStatus: 'string',
    checkOutTime: 'string',
    isCheckIn: true,
    isCheckOut: true,
  );

  final String? checkInStatus;
  final String? checkInTime;
  final String? checkOutStatus;
  final String? checkOutTime;
  final bool? isCheckIn;
  final bool? isCheckOut;

  DataAttendanceToday copyWith({
    String? checkInStatus,
    String? checkInTime,
    String? checkOutStatus,
    String? checkOutTime,
    bool? isCheckIn,
    bool? isCheckOut,
  }) {
    return DataAttendanceToday(
      checkInStatus: checkInStatus ?? this.checkInStatus,
      checkInTime: checkInTime ?? this.checkInTime,
      checkOutStatus: checkOutStatus ?? this.checkOutStatus,
      checkOutTime: checkOutTime ?? this.checkOutTime,
      isCheckIn: isCheckIn ?? this.isCheckIn,
      isCheckOut: isCheckOut ?? this.isCheckOut,
    );
  }

  @override
  List<Object?> get props => [
    checkInStatus,
    checkInTime,
    checkOutStatus,
    checkOutTime,
    isCheckIn,
    isCheckOut,
  ];
}

class MetaAttendanceToday extends Equatable {
  const MetaAttendanceToday({this.code, this.message, this.status});

  factory MetaAttendanceToday.dummy() =>
      MetaAttendanceToday(code: 0, message: 'string', status: 'string');

  final int? code;
  final String? message;
  final String? status;

  MetaAttendanceToday copyWith({int? code, String? message, String? status}) {
    return MetaAttendanceToday(
      code: code ?? this.code,
      message: message ?? this.message,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [code, message, status];
}
