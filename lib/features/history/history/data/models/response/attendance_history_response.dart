import 'dart:convert';

import 'package:equatable/equatable.dart';

class AttendanceHistoryResponse extends Equatable {
  const AttendanceHistoryResponse({this.data, this.meta});

  factory AttendanceHistoryResponse.fromMap(Map<String, dynamic> map) {
    return AttendanceHistoryResponse(
      data: map['data'] is List
          ? List.from(
              (map['data'] as List)
                  .where((element) => element != null)
                  .map((e) => DataAttendanceHistory.fromMap(e)),
            )
          : null,
      meta: map['meta'] == null
          ? null
          : MetaAttendanceHistory.fromMap(map['meta']),
    );
  }

  factory AttendanceHistoryResponse.fromJson(String source) =>
      AttendanceHistoryResponse.fromMap(json.decode(source));

  final List<DataAttendanceHistory>? data;
  final MetaAttendanceHistory? meta;

  Map<String, dynamic> toMap() {
    return {
      'data': data?.map((e) => e.toMap()).toList(),
      'meta': meta?.toMap(),
    };
  }

  String toJson() => json.encode(toMap());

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

  factory DataAttendanceHistory.fromMap(Map<String, dynamic> map) {
    return DataAttendanceHistory(
      checkInTime: map['check_in_time'],
      checkOutTime: map['check_out_time'],
      date: DateTime.tryParse(map['date'] ?? ''),
      status: map['status'],
    );
  }

  factory DataAttendanceHistory.fromJson(String source) =>
      DataAttendanceHistory.fromMap(json.decode(source));

  final String? checkInTime;
  final String? checkOutTime;
  final DateTime? date;
  final String? status;

  Map<String, dynamic> toMap() {
    return {
      'check_in_time': checkInTime,
      'check_out_time': checkOutTime,
      'date': date?.toIso8601String(),
      'status': status,
    };
  }

  String toJson() => json.encode(toMap());

  @override
  List<Object?> get props => [checkInTime, checkOutTime, date, status];
}

class MetaAttendanceHistory extends Equatable {
  const MetaAttendanceHistory({this.code, this.message, this.status});

  factory MetaAttendanceHistory.fromMap(Map<String, dynamic> map) {
    return MetaAttendanceHistory(
      code: int.tryParse(map['code']?.toString() ?? ''),
      message: map['message'],
      status: map['status'],
    );
  }

  factory MetaAttendanceHistory.fromJson(String source) =>
      MetaAttendanceHistory.fromMap(json.decode(source));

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
