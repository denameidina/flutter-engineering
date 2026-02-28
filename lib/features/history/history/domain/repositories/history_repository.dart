import 'package:morpheme_http/morpheme_http.dart';

import '../../data/models/body/attendance_history_body.dart';
import '../entities/attendance_history_entity.dart';

abstract class HistoryRepository {
  Future<Either<MorphemeFailure, AttendanceHistoryEntity>> attendanceHistory(
    AttendanceHistoryBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  });
}
