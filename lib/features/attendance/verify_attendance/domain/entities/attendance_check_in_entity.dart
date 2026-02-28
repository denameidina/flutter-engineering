import 'package:equatable/equatable.dart';

class AttendanceCheckInEntity extends Equatable {
  const AttendanceCheckInEntity({this.data, this.meta});

  factory AttendanceCheckInEntity.dummy() => AttendanceCheckInEntity(
    data: DataAttendanceCheckIn.dummy(),
    meta: MetaAttendanceCheckIn.dummy(),
  );

  final DataAttendanceCheckIn? data;
  final MetaAttendanceCheckIn? meta;

  AttendanceCheckInEntity copyWith({
    DataAttendanceCheckIn? data,
    MetaAttendanceCheckIn? meta,
  }) {
    return AttendanceCheckInEntity(
      data: data ?? this.data,
      meta: meta ?? this.meta,
    );
  }

  @override
  List<Object?> get props => [data, meta];
}

class DataAttendanceCheckIn extends Equatable {
  const DataAttendanceCheckIn({this.date, this.id, this.status, this.time});

  factory DataAttendanceCheckIn.dummy() => DataAttendanceCheckIn(
    date: 'string',
    id: 0,
    status: 'string',
    time: 'string',
  );

  final String? date;
  final int? id;
  final String? status;
  final String? time;

  DataAttendanceCheckIn copyWith({
    String? date,
    int? id,
    String? status,
    String? time,
  }) {
    return DataAttendanceCheckIn(
      date: date ?? this.date,
      id: id ?? this.id,
      status: status ?? this.status,
      time: time ?? this.time,
    );
  }

  @override
  List<Object?> get props => [date, id, status, time];
}

class MetaAttendanceCheckIn extends Equatable {
  const MetaAttendanceCheckIn({this.code, this.message, this.status});

  factory MetaAttendanceCheckIn.dummy() =>
      MetaAttendanceCheckIn(code: 0, message: 'string', status: 'string');

  final int? code;
  final String? message;
  final String? status;

  MetaAttendanceCheckIn copyWith({int? code, String? message, String? status}) {
    return MetaAttendanceCheckIn(
      code: code ?? this.code,
      message: message ?? this.message,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [code, message, status];
}
