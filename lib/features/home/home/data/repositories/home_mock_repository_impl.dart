import 'package:morpheme_http/morpheme_http.dart';

import '../../domain/entities/attendance_today_entity.dart';
import '../models/body/attendance_today_body.dart';
import '../../domain/entities/profile_entity.dart';
import '../../domain/repositories/home_repository.dart';
import '../models/body/profile_body.dart';

class HomeMockRepositoryImpl implements HomeRepository {
  @override
  Future<Either<MorphemeFailure, ProfileEntity>> profile(
    ProfileBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    return Right(ProfileEntity.dummy());
  }

  @override
  Future<Either<MorphemeFailure, AttendanceTodayEntity>> attendanceToday(
    AttendanceTodayBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    return Right(AttendanceTodayEntity.dummy());
  }
}
