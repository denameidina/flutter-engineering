import 'package:morpheme_http/morpheme_http.dart';

import '../../domain/entities/attendance_history_entity.dart';
import '../../domain/repositories/history_repository.dart';
import '../models/body/attendance_history_body.dart';

class HistoryMockRepositoryImpl implements HistoryRepository {
  @override
  Future<Either<MorphemeFailure, AttendanceHistoryEntity>> attendanceHistory(
    AttendanceHistoryBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    return Right(AttendanceHistoryEntity.dummy());
  }
}
