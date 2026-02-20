import 'package:morpheme_http/morpheme_http.dart';

import '../../data/models/body/attendance_check_in_body.dart';
import '../entities/attendance_check_in_entity.dart';
import '../repositories/verify_attendance_repository.dart';

class AttendanceCheckInUseCase
    implements UseCase<AttendanceCheckInEntity, AttendanceCheckInBody> {
  AttendanceCheckInUseCase({required this.repository});

  final VerifyAttendanceRepository repository;

  @override
  Future<Either<MorphemeFailure, AttendanceCheckInEntity>> call(
    AttendanceCheckInBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  }) {
    return repository.attendanceCheckIn(
      body,
      headers: headers,
      cacheStrategy: cacheStrategy,
    );
  }
}
