import 'package:morpheme_http/morpheme_http.dart';

import '../../data/models/body/attendance_today_body.dart';
import '../entities/attendance_today_entity.dart';
import '../../data/models/body/profile_body.dart';
import '../entities/profile_entity.dart';

abstract class HomeRepository {
  Future<Either<MorphemeFailure, ProfileEntity>> profile(
    ProfileBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  });
  Future<Either<MorphemeFailure, AttendanceTodayEntity>> attendanceToday(
    AttendanceTodayBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  });
}
