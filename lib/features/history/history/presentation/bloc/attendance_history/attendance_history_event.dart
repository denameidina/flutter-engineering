part of 'attendance_history_bloc.dart';

@immutable
abstract class AttendanceHistoryEvent extends Equatable {}

class FetchAttendanceHistory extends AttendanceHistoryEvent {
  FetchAttendanceHistory(
    this.body, {
    this.headers,
    this.extra,
    this.cacheStrategy,
  });

  final AttendanceHistoryBody body;
  final Map<String, String>? headers;
  final dynamic extra;
  final CacheStrategy? cacheStrategy;

  @override
  List<Object?> get props => [body, headers, extra, cacheStrategy];
}

class CancelAttendanceHistory extends AttendanceHistoryEvent {
  CancelAttendanceHistory({this.extra});

  final dynamic extra;

  @override
  List<Object?> get props => [extra];
}
