import 'package:morpheme_http/morpheme_http.dart';

import '../../data/models/body/attendance_history_body.dart';
import '../entities/attendance_history_entity.dart';
import '../repositories/history_repository.dart';

class AttendanceHistoryUseCase
    implements UseCase<AttendanceHistoryEntity, AttendanceHistoryBody> {
  AttendanceHistoryUseCase({required this.repository});

  final HistoryRepository repository;

  @override
  Future<Either<MorphemeFailure, AttendanceHistoryEntity>> call(
    AttendanceHistoryBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  }) {
    return repository.attendanceHistory(
      body,
      headers: headers,
      cacheStrategy: cacheStrategy,
    );
  }
}
