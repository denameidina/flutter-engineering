import 'package:morpheme_http/morpheme_http.dart';

import '../../data/models/body/attendance_today_body.dart';
import '../entities/attendance_today_entity.dart';
import '../repositories/home_repository.dart';

class AttendanceTodayUseCase
    implements UseCase<AttendanceTodayEntity, AttendanceTodayBody> {
  AttendanceTodayUseCase({required this.repository});

  final HomeRepository repository;

  @override
  Future<Either<MorphemeFailure, AttendanceTodayEntity>> call(
    AttendanceTodayBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  }) {
    return repository.attendanceToday(
      body,
      headers: headers,
      cacheStrategy: cacheStrategy,
    );
  }
}
