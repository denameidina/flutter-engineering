part of 'attendance_check_in_bloc.dart';

@immutable
abstract class AttendanceCheckInEvent extends Equatable {}

class FetchAttendanceCheckIn extends AttendanceCheckInEvent {
  FetchAttendanceCheckIn(
    this.body, {
    this.headers,
    this.extra,
    this.cacheStrategy,
  });

  final AttendanceCheckInBody body;
  final Map<String, String>? headers;
  final dynamic extra;
  final CacheStrategy? cacheStrategy;

  @override
  List<Object?> get props => [body, headers, extra, cacheStrategy];
}

class CancelAttendanceCheckIn extends AttendanceCheckInEvent {
  CancelAttendanceCheckIn({this.extra});

  final dynamic extra;

  @override
  List<Object?> get props => [extra];
}
