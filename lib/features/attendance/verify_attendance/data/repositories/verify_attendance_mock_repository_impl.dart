import 'package:morpheme_http/morpheme_http.dart';

import '../../domain/entities/attendance_check_out_entity.dart';
import '../models/body/attendance_check_out_body.dart';
import '../../domain/entities/attendance_check_in_entity.dart';
import '../models/body/attendance_check_in_body.dart';
import '../../domain/entities/upload_file_entity.dart';
import '../models/body/upload_file_body.dart';
import '../../domain/entities/attendance_today_entity.dart';
import '../models/body/attendance_today_body.dart';
import '../../domain/entities/detail_company_entity.dart';
import '../../domain/repositories/verify_attendance_repository.dart';
import '../models/body/detail_company_body.dart';

class VerifyAttendanceMockRepositoryImpl implements VerifyAttendanceRepository {
  @override
  Future<Either<MorphemeFailure, DetailCompanyEntity>> detailCompany(
    DetailCompanyBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    return Right(DetailCompanyEntity.dummy());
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

  @override
  Future<Either<MorphemeFailure, UploadFileEntity>> uploadFile(
    UploadFileBody body, {
    Map<String, String>? headers,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    return Right(UploadFileEntity.dummy());
  }

  @override
  Future<Either<MorphemeFailure, AttendanceCheckInEntity>> attendanceCheckIn(
    AttendanceCheckInBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    return Right(AttendanceCheckInEntity.dummy());
  }

  @override
  Future<Either<MorphemeFailure, AttendanceCheckOutEntity>> attendanceCheckOut(
    AttendanceCheckOutBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    return Right(AttendanceCheckOutEntity.dummy());
  }
}
