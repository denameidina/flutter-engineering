// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'dart:convert';

import 'package:morpheme_flutter_lite/features/history/history/data/datasources/history_remote_data_source.dart';
import 'package:morpheme_flutter_lite/features/history/history/data/models/body/attendance_history_body.dart'
    as body_attendance_history;
import 'package:morpheme_flutter_lite/features/history/history/data/models/response/attendance_history_response.dart'
    as response_attendance_history;
import 'package:morpheme_flutter_lite/core/endpoints/morpheme_endpoints.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:mocktail/mocktail.dart';
import 'package:morpheme_http/morpheme_http.dart';

class MockMorphemeHttp extends Mock implements MorphemeHttp {}

Future<void> main() async {
  initializeDateFormatting();

  late MockMorphemeHttp http;
  late HistoryRemoteDataSource remoteDataSource;

  final urlAttendanceHistory = MorphemeEndpoints.attendanceHistory;
  const bodyAttendanceHistory = body_attendance_history.AttendanceHistoryBody(
    month: 0,
    year: 0,
    status: 'string',
  );

  setUp(() {
    http = MockMorphemeHttp();
    remoteDataSource = HistoryRemoteDataSourceImpl(http: http);
  });

  group('AttendanceHistory Api Remote Data Source', () {
    test('should peform fetch & return response', () async {
      // arrange
      when(
        () => http.get(
          urlAttendanceHistory,
          body: bodyAttendanceHistory.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenAnswer((_) async => Response('{}', 200));
      // act
      final result = await remoteDataSource.attendanceHistory(
        bodyAttendanceHistory,
      );
      // assert
      verify(
        () => http.get(
          urlAttendanceHistory,
          body: bodyAttendanceHistory.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      );
      expect(
        result,
        isA<response_attendance_history.AttendanceHistoryResponse>(),
      );
    });

    test('should throw a RedirectionException when the server error', () async {
      // arrange
      when(
        () => http.get(
          urlAttendanceHistory,
          body: bodyAttendanceHistory.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenThrow(RedirectionException(statusCode: 300, jsonBody: '{}'));
      // act
      final call = remoteDataSource.attendanceHistory;
      // assert
      expect(
        () => call(bodyAttendanceHistory),
        throwsA(isA<RedirectionException>()),
      );
    });

    test('should throw a ClientException when the server error', () async {
      // arrange
      when(
        () => http.get(
          urlAttendanceHistory,
          body: bodyAttendanceHistory.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenThrow(ClientException(statusCode: 400, jsonBody: '{}'));
      // act
      final call = remoteDataSource.attendanceHistory;
      // assert
      expect(
        () => call(bodyAttendanceHistory),
        throwsA(isA<ClientException>()),
      );
    });

    test('should throw a ServerException when the server error', () async {
      // arrange
      when(
        () => http.get(
          urlAttendanceHistory,
          body: bodyAttendanceHistory.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenThrow(ServerException(statusCode: 500, jsonBody: '{}'));
      // act
      final call = remoteDataSource.attendanceHistory;
      // assert
      expect(
        () => call(bodyAttendanceHistory),
        throwsA(isA<ServerException>()),
      );
    });

    test('should throw a TimeoutException when the server error', () async {
      // arrange
      when(
        () => http.get(
          urlAttendanceHistory,
          body: bodyAttendanceHistory.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenThrow(TimeoutException());
      // act
      final call = remoteDataSource.attendanceHistory;
      // assert
      expect(
        () => call(bodyAttendanceHistory),
        throwsA(isA<TimeoutException>()),
      );
    });

    test(
      'should throw a UnauthorizedException when the server error',
      () async {
        // arrange
        when(
          () => http.get(
            urlAttendanceHistory,
            body: bodyAttendanceHistory.toMap(),
            cacheStrategy: AsyncOrCacheStrategy(),
          ),
        ).thenThrow(UnauthorizedException(statusCode: 401, jsonBody: '{}'));
        // act
        final call = remoteDataSource.attendanceHistory;
        // assert
        expect(
          () => call(bodyAttendanceHistory),
          throwsA(isA<UnauthorizedException>()),
        );
      },
    );

    test(
      'should throw a RefreshTokenException when the server error',
      () async {
        // arrange
        when(
          () => http.get(
            urlAttendanceHistory,
            body: bodyAttendanceHistory.toMap(),
            cacheStrategy: AsyncOrCacheStrategy(),
          ),
        ).thenThrow(RefreshTokenException(statusCode: 401, jsonBody: '{}'));
        // act
        final call = remoteDataSource.attendanceHistory;
        // assert
        expect(
          () => call(bodyAttendanceHistory),
          throwsA(isA<RefreshTokenException>()),
        );
      },
    );

    test('should throw a NoInternetException when the server error', () async {
      // arrange
      when(
        () => http.get(
          urlAttendanceHistory,
          body: bodyAttendanceHistory.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenThrow(NoInternetException());
      // act
      final call = remoteDataSource.attendanceHistory;
      // assert
      expect(
        () => call(bodyAttendanceHistory),
        throwsA(isA<NoInternetException>()),
      );
    });
  });
}
