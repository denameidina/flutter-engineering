import 'dart:convert';

import 'package:equatable/equatable.dart';

class AttendanceCheckInResponse extends Equatable {
  const AttendanceCheckInResponse({this.data, this.meta});

  factory AttendanceCheckInResponse.fromMap(Map<String, dynamic> map) {
    return AttendanceCheckInResponse(
      data: map['data'] == null
          ? null
          : DataAttendanceCheckIn.fromMap(map['data']),
      meta: map['meta'] == null
          ? null
          : MetaAttendanceCheckIn.fromMap(map['meta']),
    );
  }

  factory AttendanceCheckInResponse.fromJson(String source) =>
      AttendanceCheckInResponse.fromMap(json.decode(source));

  final DataAttendanceCheckIn? data;
  final MetaAttendanceCheckIn? meta;

  Map<String, dynamic> toMap() {
    return {'data': data?.toMap(), 'meta': meta?.toMap()};
  }

  String toJson() => json.encode(toMap());

  @override
  List<Object?> get props => [data, meta];
}

class DataAttendanceCheckIn extends Equatable {
  const DataAttendanceCheckIn({this.date, this.id, this.status, this.time});

  factory DataAttendanceCheckIn.fromMap(Map<String, dynamic> map) {
    return DataAttendanceCheckIn(
      date: map['date'],
      id: int.tryParse(map['id']?.toString() ?? ''),
      status: map['status'],
      time: map['time'],
    );
  }

  factory DataAttendanceCheckIn.fromJson(String source) =>
      DataAttendanceCheckIn.fromMap(json.decode(source));

  final String? date;
  final int? id;
  final String? status;
  final String? time;

  Map<String, dynamic> toMap() {
    return {'date': date, 'id': id, 'status': status, 'time': time};
  }

  String toJson() => json.encode(toMap());

  @override
  List<Object?> get props => [date, id, status, time];
}

class MetaAttendanceCheckIn extends Equatable {
  const MetaAttendanceCheckIn({this.code, this.message, this.status});

  factory MetaAttendanceCheckIn.fromMap(Map<String, dynamic> map) {
    return MetaAttendanceCheckIn(
      code: int.tryParse(map['code']?.toString() ?? ''),
      message: map['message'],
      status: map['status'],
    );
  }

  factory MetaAttendanceCheckIn.fromJson(String source) =>
      MetaAttendanceCheckIn.fromMap(json.decode(source));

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
