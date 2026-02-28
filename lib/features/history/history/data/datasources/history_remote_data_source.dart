import 'package:morpheme_http/morpheme_http.dart';
import 'package:morpheme_flutter_lite/core/endpoints/morpheme_endpoints.dart';

import '../models/body/attendance_history_body.dart';
import '../models/response/attendance_history_response.dart';

abstract class HistoryRemoteDataSource {
  Future<AttendanceHistoryResponse> attendanceHistory(
    AttendanceHistoryBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  });
}

class HistoryRemoteDataSourceImpl implements HistoryRemoteDataSource {
  HistoryRemoteDataSourceImpl({required this.http});

  final MorphemeHttp http;

  @override
  Future<AttendanceHistoryResponse> attendanceHistory(
    AttendanceHistoryBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  }) async {
    final response = await http.get(
      MorphemeEndpoints.attendanceHistory,
      body: body.toMap(),
      headers: headers,
      cacheStrategy: cacheStrategy ?? AsyncOrCacheStrategy(),
    );
    return AttendanceHistoryResponse.fromJson(response.body);
  }
}
