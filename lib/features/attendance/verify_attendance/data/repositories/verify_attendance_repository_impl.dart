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
import '../../mapper.dart';
import '../../domain/repositories/verify_attendance_repository.dart';
import '../datasources/verify_attendance_remote_data_source.dart';
import '../models/body/detail_company_body.dart';

class VerifyAttendanceRepositoryImpl implements VerifyAttendanceRepository {
  VerifyAttendanceRepositoryImpl({required this.remoteDataSource});
  final VerifyAttendanceRemoteDataSource remoteDataSource;
  @override
  Future<Either<MorphemeFailure, DetailCompanyEntity>> detailCompany(
    DetailCompanyBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  }) async {
    try {
      final data = await remoteDataSource.detailCompany(
        body,
        headers: headers,
        cacheStrategy: cacheStrategy,
      );
      return Right(data.toEntity());
    } on MorphemeException catch (e) {
      return Left(e.toMorphemeFailure());
    } catch (e) {
      return Left(InternalFailure(e.toString()));
    }
  }

  @override
  Future<Either<MorphemeFailure, AttendanceTodayEntity>> attendanceToday(
    AttendanceTodayBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  }) async {
    try {
      final data = await remoteDataSource.attendanceToday(
        body,
        headers: headers,
        cacheStrategy: cacheStrategy,
      );
      return Right(data.toEntity());
    } on MorphemeException catch (e) {
      return Left(e.toMorphemeFailure());
    } catch (e) {
      return Left(InternalFailure(e.toString()));
    }
  }

  @override
  Future<Either<MorphemeFailure, UploadFileEntity>> uploadFile(
    UploadFileBody body, {
    Map<String, String>? headers,
  }) async {
    try {
      final data = await remoteDataSource.uploadFile(body, headers: headers);
      return Right(data.toEntity());
    } on MorphemeException catch (e) {
      return Left(e.toMorphemeFailure());
    } catch (e) {
      return Left(InternalFailure(e.toString()));
    }
  }

  @override
  Future<Either<MorphemeFailure, AttendanceCheckInEntity>> attendanceCheckIn(
    AttendanceCheckInBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  }) async {
    try {
      final data = await remoteDataSource.attendanceCheckIn(
        body,
        headers: headers,
        cacheStrategy: cacheStrategy,
      );
      return Right(data.toEntity());
    } on MorphemeException catch (e) {
      return Left(e.toMorphemeFailure());
    } catch (e) {
      return Left(InternalFailure(e.toString()));
    }
  }

  @override
  Future<Either<MorphemeFailure, AttendanceCheckOutEntity>> attendanceCheckOut(
    AttendanceCheckOutBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  }) async {
    try {
      final data = await remoteDataSource.attendanceCheckOut(
        body,
        headers: headers,
        cacheStrategy: cacheStrategy,
      );
      return Right(data.toEntity());
    } on MorphemeException catch (e) {
      return Left(e.toMorphemeFailure());
    } catch (e) {
      return Left(InternalFailure(e.toString()));
    }
  }
}
