import 'package:equatable/equatable.dart';

class AttendanceTodayBody extends Equatable {
  const AttendanceTodayBody({this.rawBody});

  final Map<String, dynamic>? rawBody;

  Map<String, dynamic> toMap() {
    return {if (rawBody?.isNotEmpty ?? false) ...rawBody ?? {}};
  }

  @override
  List<Object?> get props => [rawBody];
}
