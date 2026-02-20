import 'package:morpheme_http/morpheme_http.dart';

import '../models/body/attendance_check_out_body.dart';
import '../models/response/attendance_check_out_response.dart';
import '../models/body/attendance_check_in_body.dart';
import '../models/response/attendance_check_in_response.dart';
import '../models/body/upload_file_body.dart';
import '../models/response/upload_file_response.dart';
import '../models/body/attendance_today_body.dart';
import '../models/response/attendance_today_response.dart';
import 'package:morpheme_flutter_lite/core/endpoints/morpheme_endpoints.dart';

import '../models/body/detail_company_body.dart';
import '../models/response/detail_company_response.dart';

abstract class VerifyAttendanceRemoteDataSource {
  Future<AttendanceCheckOutResponse> attendanceCheckOut(
    AttendanceCheckOutBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  });
  Future<AttendanceCheckInResponse> attendanceCheckIn(
    AttendanceCheckInBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  });
  Future<UploadFileResponse> uploadFile(
    UploadFileBody body, {
    Map<String, String>? headers,
  });
  Future<AttendanceTodayResponse> attendanceToday(
    AttendanceTodayBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  });
  Future<DetailCompanyResponse> detailCompany(
    DetailCompanyBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  });
}

class VerifyAttendanceRemoteDataSourceImpl
    implements VerifyAttendanceRemoteDataSource {
  VerifyAttendanceRemoteDataSourceImpl({required this.http});

  final MorphemeHttp http;

  @override
  Future<DetailCompanyResponse> detailCompany(
    DetailCompanyBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  }) async {
    final response = await http.get(
      MorphemeEndpoints.detailCompany(body.id),
      body: body.toMap(),
      headers: headers,
      cacheStrategy: cacheStrategy ?? AsyncOrCacheStrategy(),
    );
    return DetailCompanyResponse.fromJson(response.body);
  }

  @override
  Future<AttendanceTodayResponse> attendanceToday(
    AttendanceTodayBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  }) async {
    final response = await http.get(
      MorphemeEndpoints.attendanceToday,
      body: body.toMap(),
      headers: headers,
      cacheStrategy: cacheStrategy ?? AsyncOrCacheStrategy(),
    );
    return AttendanceTodayResponse.fromJson(response.body);
  }

  @override
  Future<UploadFileResponse> uploadFile(
    UploadFileBody body, {
    Map<String, String>? headers,
  }) async {
    final response = await http.postMultipart(
      MorphemeEndpoints.uploadFile,
      body: body.toMap().map((key, value) => MapEntry(key, value.toString())),
      files: body.files,
      headers: headers,
    );
    return UploadFileResponse.fromJson(response.body);
  }

  @override
  Future<AttendanceCheckInResponse> attendanceCheckIn(
    AttendanceCheckInBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  }) async {
    final response = await http.post(
      MorphemeEndpoints.attendanceCheckIn,
      body: body.toMap(),
      headers: headers,
      cacheStrategy: cacheStrategy ?? JustAsyncStrategy(),
    );
    return AttendanceCheckInResponse.fromJson(response.body);
  }

  @override
  Future<AttendanceCheckOutResponse> attendanceCheckOut(
    AttendanceCheckOutBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  }) async {
    final response = await http.post(
      MorphemeEndpoints.attendanceCheckOut,
      body: body.toMap(),
      headers: headers,
      cacheStrategy: cacheStrategy ?? JustAsyncStrategy(),
    );
    return AttendanceCheckOutResponse.fromJson(response.body);
  }
}
