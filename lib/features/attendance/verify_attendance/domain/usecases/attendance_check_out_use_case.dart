import 'package:morpheme_http/morpheme_http.dart';

import '../../data/models/body/attendance_check_out_body.dart';
import '../entities/attendance_check_out_entity.dart';
import '../repositories/verify_attendance_repository.dart';

class AttendanceCheckOutUseCase
    implements UseCase<AttendanceCheckOutEntity, AttendanceCheckOutBody> {
  AttendanceCheckOutUseCase({required this.repository});

  final VerifyAttendanceRepository repository;

  @override
  Future<Either<MorphemeFailure, AttendanceCheckOutEntity>> call(
    AttendanceCheckOutBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  }) {
    return repository.attendanceCheckOut(
      body,
      headers: headers,
      cacheStrategy: cacheStrategy,
    );
  }
}
