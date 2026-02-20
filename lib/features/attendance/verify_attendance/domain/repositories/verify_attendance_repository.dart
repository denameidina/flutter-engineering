import 'package:morpheme_http/morpheme_http.dart';

import '../../data/models/body/attendance_check_out_body.dart';
import '../entities/attendance_check_out_entity.dart';
import '../../data/models/body/attendance_check_in_body.dart';
import '../entities/attendance_check_in_entity.dart';
import '../../data/models/body/upload_file_body.dart';
import '../entities/upload_file_entity.dart';
import '../../data/models/body/attendance_today_body.dart';
import '../entities/attendance_today_entity.dart';
import '../../data/models/body/detail_company_body.dart';
import '../entities/detail_company_entity.dart';

abstract class VerifyAttendanceRepository {
  Future<Either<MorphemeFailure, DetailCompanyEntity>> detailCompany(
    DetailCompanyBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  });
  Future<Either<MorphemeFailure, AttendanceTodayEntity>> attendanceToday(
    AttendanceTodayBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  });
  Future<Either<MorphemeFailure, UploadFileEntity>> uploadFile(
    UploadFileBody body, {
    Map<String, String>? headers,
  });
  Future<Either<MorphemeFailure, AttendanceCheckInEntity>> attendanceCheckIn(
    AttendanceCheckInBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  });
  Future<Either<MorphemeFailure, AttendanceCheckOutEntity>> attendanceCheckOut(
    AttendanceCheckOutBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  });
}
