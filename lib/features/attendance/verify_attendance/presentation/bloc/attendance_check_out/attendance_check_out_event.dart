part of 'attendance_check_out_bloc.dart';

@immutable
abstract class AttendanceCheckOutEvent extends Equatable {}

class FetchAttendanceCheckOut extends AttendanceCheckOutEvent {
  FetchAttendanceCheckOut(
    this.body, {
    this.headers,
    this.extra,
    this.cacheStrategy,
  });

  final AttendanceCheckOutBody body;
  final Map<String, String>? headers;
  final dynamic extra;
  final CacheStrategy? cacheStrategy;

  @override
  List<Object?> get props => [body, headers, extra, cacheStrategy];
}

class CancelAttendanceCheckOut extends AttendanceCheckOutEvent {
  CancelAttendanceCheckOut({this.extra});

  final dynamic extra;

  @override
  List<Object?> get props => [extra];
}
