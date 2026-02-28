import 'package:equatable/equatable.dart';

class AttendanceHistoryBody extends Equatable {
  const AttendanceHistoryBody({
    this.rawBody,

    this.month,
    this.year,
    this.status,
  });

  final Map<String, dynamic>? rawBody;
  final int? month;
  final int? year;
  final String? status;

  Map<String, dynamic> toMap() {
    return {
      if (rawBody?.isNotEmpty ?? false) ...rawBody ?? {},
      if (month != null) 'month': month,
      if (year != null) 'year': year,
      if (status != null) 'status': status,
    };
  }

  @override
  List<Object?> get props => [rawBody, month, year, status];
}
