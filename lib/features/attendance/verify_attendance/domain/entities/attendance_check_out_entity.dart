import 'package:equatable/equatable.dart';

class AttendanceCheckOutEntity extends Equatable {
  const AttendanceCheckOutEntity({this.data, this.meta});

  final DataAttendanceCheckOut? data;
  final MetaAttendanceCheckOut? meta;

  AttendanceCheckOutEntity copyWith({
    DataAttendanceCheckOut? data,
    MetaAttendanceCheckOut? meta,
  }) {
    return AttendanceCheckOutEntity(
      data: data ?? this.data,
      meta: meta ?? this.meta,
    );
  }

  @override
  List<Object?> get props => [data, meta];
}

class DataAttendanceCheckOut extends Equatable {
  const DataAttendanceCheckOut({this.checkOutTime, this.id});

  final String? checkOutTime;
  final int? id;

  DataAttendanceCheckOut copyWith({String? checkOutTime, int? id}) {
    return DataAttendanceCheckOut(
      checkOutTime: checkOutTime ?? this.checkOutTime,
      id: id ?? this.id,
    );
  }

  @override
  List<Object?> get props => [checkOutTime, id];
}

class MetaAttendanceCheckOut extends Equatable {
  const MetaAttendanceCheckOut({this.code, this.message, this.status});

  final int? code;
  final String? message;
  final String? status;

  MetaAttendanceCheckOut copyWith({
    int? code,
    String? message,
    String? status,
  }) {
    return MetaAttendanceCheckOut(
      code: code ?? this.code,
      message: message ?? this.message,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [code, message, status];
}
