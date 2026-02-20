import 'package:morpheme_http/morpheme_http.dart';

import '../models/body/attendance_today_body.dart';
import '../models/response/attendance_today_response.dart';
import 'package:morpheme_flutter_lite/core/endpoints/morpheme_endpoints.dart';

import '../models/body/profile_body.dart';
import '../models/response/profile_response.dart';

abstract class HomeRemoteDataSource {
  Future<AttendanceTodayResponse> attendanceToday(
    AttendanceTodayBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  });
  Future<ProfileResponse> profile(
    ProfileBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  });
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  HomeRemoteDataSourceImpl({required this.http});

  final MorphemeHttp http;

  @override
  Future<ProfileResponse> profile(
    ProfileBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  }) async {
    final response = await http.get(
      MorphemeEndpoints.profile,
      body: body.toMap(),
      headers: headers,
      cacheStrategy: cacheStrategy ?? AsyncOrCacheStrategy(),
    );
    return ProfileResponse.fromJson(response.body);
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
}
