part of 'attendance_today_bloc.dart';

@immutable
abstract class AttendanceTodayEvent extends Equatable {}

class FetchAttendanceToday extends AttendanceTodayEvent {
  FetchAttendanceToday(
    this.body, {
    this.headers,
    this.extra,
    this.cacheStrategy,
  });

  final AttendanceTodayBody body;
  final Map<String, String>? headers;
  final dynamic extra;
  final CacheStrategy? cacheStrategy;

  @override
  List<Object?> get props => [body, headers, extra, cacheStrategy];
}

class CancelAttendanceToday extends AttendanceTodayEvent {
  CancelAttendanceToday({this.extra});

  final dynamic extra;

  @override
  List<Object?> get props => [extra];
}
