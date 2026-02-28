import 'package:equatable/equatable.dart';

class AttendanceHistoryEntity extends Equatable {
  const AttendanceHistoryEntity({this.data, this.meta});

  factory AttendanceHistoryEntity.dummy() => AttendanceHistoryEntity(
    data: [DataAttendanceHistory.dummy()],
    meta: MetaAttendanceHistory.dummy(),
  );

  final List<DataAttendanceHistory>? data;
  final MetaAttendanceHistory? meta;

  AttendanceHistoryEntity copyWith({
    List<DataAttendanceHistory>? data,
    MetaAttendanceHistory? meta,
  }) {
    return AttendanceHistoryEntity(
      data: data ?? this.data,
      meta: meta ?? this.meta,
    );
  }

  @override
  List<Object?> get props => [data, meta];
}

class DataAttendanceHistory extends Equatable {
  const DataAttendanceHistory({
    this.checkInTime,
    this.checkOutTime,
    this.date,
    this.status,
  });

  factory DataAttendanceHistory.dummy() => DataAttendanceHistory(
    checkInTime: 'string',
    checkOutTime: 'string',
    date: DateTime.now(),
    status: 'string',
  );

  final String? checkInTime;
  final String? checkOutTime;
  final DateTime? date;
  final String? status;

  DataAttendanceHistory copyWith({
    String? checkInTime,
    String? checkOutTime,
    DateTime? date,
    String? status,
  }) {
    return DataAttendanceHistory(
      checkInTime: checkInTime ?? this.checkInTime,
      checkOutTime: checkOutTime ?? this.checkOutTime,
      date: date ?? this.date,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [checkInTime, checkOutTime, date, status];
}

class MetaAttendanceHistory extends Equatable {
  const MetaAttendanceHistory({this.code, this.message, this.status});

  factory MetaAttendanceHistory.dummy() =>
      MetaAttendanceHistory(code: 0, message: 'string', status: 'string');

  final int? code;
  final String? message;
  final String? status;

  MetaAttendanceHistory copyWith({int? code, String? message, String? status}) {
    return MetaAttendanceHistory(
      code: code ?? this.code,
      message: message ?? this.message,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [code, message, status];
}
