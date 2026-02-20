import 'dart:convert';

import 'package:equatable/equatable.dart';

class AttendanceCheckOutResponse extends Equatable {
  const AttendanceCheckOutResponse({this.data, this.meta});

  factory AttendanceCheckOutResponse.fromMap(Map<String, dynamic> map) {
    return AttendanceCheckOutResponse(
      data: map['data'] == null
          ? null
          : DataAttendanceCheckOut.fromMap(map['data']),
      meta: map['meta'] == null
          ? null
          : MetaAttendanceCheckOut.fromMap(map['meta']),
    );
  }

  factory AttendanceCheckOutResponse.fromJson(String source) =>
      AttendanceCheckOutResponse.fromMap(json.decode(source));

  final DataAttendanceCheckOut? data;
  final MetaAttendanceCheckOut? meta;

  Map<String, dynamic> toMap() {
    return {'data': data?.toMap(), 'meta': meta?.toMap()};
  }

  String toJson() => json.encode(toMap());

  @override
  List<Object?> get props => [data, meta];
}

class DataAttendanceCheckOut extends Equatable {
  const DataAttendanceCheckOut({this.checkOutTime, this.id});

  factory DataAttendanceCheckOut.fromMap(Map<String, dynamic> map) {
    return DataAttendanceCheckOut(
      checkOutTime: map['check_out_time'],
      id: int.tryParse(map['id']?.toString() ?? ''),
    );
  }

  factory DataAttendanceCheckOut.fromJson(String source) =>
      DataAttendanceCheckOut.fromMap(json.decode(source));

  final String? checkOutTime;
  final int? id;

  Map<String, dynamic> toMap() {
    return {'check_out_time': checkOutTime, 'id': id};
  }

  String toJson() => json.encode(toMap());

  @override
  List<Object?> get props => [checkOutTime, id];
}

class MetaAttendanceCheckOut extends Equatable {
  const MetaAttendanceCheckOut({this.code, this.message, this.status});

  factory MetaAttendanceCheckOut.fromMap(Map<String, dynamic> map) {
    return MetaAttendanceCheckOut(
      code: int.tryParse(map['code']?.toString() ?? ''),
      message: map['message'],
      status: map['status'],
    );
  }

  factory MetaAttendanceCheckOut.fromJson(String source) =>
      MetaAttendanceCheckOut.fromMap(json.decode(source));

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
