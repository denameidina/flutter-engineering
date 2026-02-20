import 'dart:convert';

import 'package:equatable/equatable.dart';

class AttendanceTodayResponse extends Equatable {
  const AttendanceTodayResponse({this.data, this.meta});

  factory AttendanceTodayResponse.fromMap(Map<String, dynamic> map) {
    return AttendanceTodayResponse(
      data: map['data'] == null
          ? null
          : DataAttendanceToday.fromMap(map['data']),
      meta: map['meta'] == null
          ? null
          : MetaAttendanceToday.fromMap(map['meta']),
    );
  }

  factory AttendanceTodayResponse.fromJson(String source) =>
      AttendanceTodayResponse.fromMap(json.decode(source));

  final DataAttendanceToday? data;
  final MetaAttendanceToday? meta;

  Map<String, dynamic> toMap() {
    return {'data': data?.toMap(), 'meta': meta?.toMap()};
  }

  String toJson() => json.encode(toMap());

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

  factory DataAttendanceToday.fromMap(Map<String, dynamic> map) {
    return DataAttendanceToday(
      checkInStatus: map['check_in_status'],
      checkInTime: map['check_in_time'],
      checkOutStatus: map['check_out_status'],
      checkOutTime: map['check_out_time'],
      isCheckIn: map['is_check_in'],
      isCheckOut: map['is_check_out'],
    );
  }

  factory DataAttendanceToday.fromJson(String source) =>
      DataAttendanceToday.fromMap(json.decode(source));

  final String? checkInStatus;
  final String? checkInTime;
  final String? checkOutStatus;
  final String? checkOutTime;
  final bool? isCheckIn;
  final bool? isCheckOut;

  Map<String, dynamic> toMap() {
    return {
      'check_in_status': checkInStatus,
      'check_in_time': checkInTime,
      'check_out_status': checkOutStatus,
      'check_out_time': checkOutTime,
      'is_check_in': isCheckIn,
      'is_check_out': isCheckOut,
    };
  }

  String toJson() => json.encode(toMap());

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

  factory MetaAttendanceToday.fromMap(Map<String, dynamic> map) {
    return MetaAttendanceToday(
      code: int.tryParse(map['code']?.toString() ?? ''),
      message: map['message'],
      status: map['status'],
    );
  }

  factory MetaAttendanceToday.fromJson(String source) =>
      MetaAttendanceToday.fromMap(json.decode(source));

  final int? code;
  final String? message;
  final String? status;

  Map<String, dynamic> toMap() {
    return {'code': code, 'message': message, 'status': status};
  }

  String toJson() => json.encode(toMap());

  @override
  List<Object?> get props => [code, message, status];
}
