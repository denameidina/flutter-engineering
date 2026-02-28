// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'dart:convert';

import 'package:morpheme_flutter_lite/features/home/home/data/datasources/home_remote_data_source.dart';
import 'package:morpheme_flutter_lite/features/home/home/data/models/body/profile_body.dart'
    as body_profile;
import 'package:morpheme_flutter_lite/features/home/home/data/models/response/profile_response.dart'
    as response_profile;
import 'package:morpheme_flutter_lite/features/home/home/data/models/body/attendance_today_body.dart'
    as body_attendance_today;
import 'package:morpheme_flutter_lite/features/home/home/data/models/response/attendance_today_response.dart'
    as response_attendance_today;
import 'package:morpheme_flutter_lite/core/endpoints/morpheme_endpoints.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:mocktail/mocktail.dart';
import 'package:morpheme_http/morpheme_http.dart';

class MockMorphemeHttp extends Mock implements MorphemeHttp {}

Future<void> main() async {
  initializeDateFormatting();

  late MockMorphemeHttp http;
  late HomeRemoteDataSource remoteDataSource;

  final urlProfile = MorphemeEndpoints.profile;
  const bodyProfile = body_profile.ProfileBody();
  final urlAttendanceToday = MorphemeEndpoints.attendanceToday;
  const bodyAttendanceToday = body_attendance_today.AttendanceTodayBody();

  setUp(() {
    http = MockMorphemeHttp();
    remoteDataSource = HomeRemoteDataSourceImpl(http: http);
  });

  group('Profile Api Remote Data Source', () {
    test('should peform fetch & return response', () async {
      // arrange
      when(
        () => http.get(
          urlProfile,
          body: bodyProfile.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenAnswer((_) async => Response('{}', 200));
      // act
      final result = await remoteDataSource.profile(bodyProfile);
      // assert
      verify(
        () => http.get(
          urlProfile,
          body: bodyProfile.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      );
      expect(result, isA<response_profile.ProfileResponse>());
    });

    test('should throw a RedirectionException when the server error', () async {
      // arrange
      when(
        () => http.get(
          urlProfile,
          body: bodyProfile.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenThrow(RedirectionException(statusCode: 300, jsonBody: '{}'));
      // act
      final call = remoteDataSource.profile;
      // assert
      expect(() => call(bodyProfile), throwsA(isA<RedirectionException>()));
    });

    test('should throw a ClientException when the server error', () async {
      // arrange
      when(
        () => http.get(
          urlProfile,
          body: bodyProfile.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenThrow(ClientException(statusCode: 400, jsonBody: '{}'));
      // act
      final call = remoteDataSource.profile;
      // assert
      expect(() => call(bodyProfile), throwsA(isA<ClientException>()));
    });

    test('should throw a ServerException when the server error', () async {
      // arrange
      when(
        () => http.get(
          urlProfile,
          body: bodyProfile.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenThrow(ServerException(statusCode: 500, jsonBody: '{}'));
      // act
      final call = remoteDataSource.profile;
      // assert
      expect(() => call(bodyProfile), throwsA(isA<ServerException>()));
    });

    test('should throw a TimeoutException when the server error', () async {
      // arrange
      when(
        () => http.get(
          urlProfile,
          body: bodyProfile.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenThrow(TimeoutException());
      // act
      final call = remoteDataSource.profile;
      // assert
      expect(() => call(bodyProfile), throwsA(isA<TimeoutException>()));
    });

    test(
      'should throw a UnauthorizedException when the server error',
      () async {
        // arrange
        when(
          () => http.get(
            urlProfile,
            body: bodyProfile.toMap(),
            cacheStrategy: AsyncOrCacheStrategy(),
          ),
        ).thenThrow(UnauthorizedException(statusCode: 401, jsonBody: '{}'));
        // act
        final call = remoteDataSource.profile;
        // assert
        expect(() => call(bodyProfile), throwsA(isA<UnauthorizedException>()));
      },
    );

    test(
      'should throw a RefreshTokenException when the server error',
      () async {
        // arrange
        when(
          () => http.get(
            urlProfile,
            body: bodyProfile.toMap(),
            cacheStrategy: AsyncOrCacheStrategy(),
          ),
        ).thenThrow(RefreshTokenException(statusCode: 401, jsonBody: '{}'));
        // act
        final call = remoteDataSource.profile;
        // assert
        expect(() => call(bodyProfile), throwsA(isA<RefreshTokenException>()));
      },
    );

    test('should throw a NoInternetException when the server error', () async {
      // arrange
      when(
        () => http.get(
          urlProfile,
          body: bodyProfile.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenThrow(NoInternetException());
      // act
      final call = remoteDataSource.profile;
      // assert
      expect(() => call(bodyProfile), throwsA(isA<NoInternetException>()));
    });
  });

  group('AttendanceToday Api Remote Data Source', () {
    test('should peform fetch & return response', () async {
      // arrange
      when(
        () => http.get(
          urlAttendanceToday,
          body: bodyAttendanceToday.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenAnswer((_) async => Response('{}', 200));
      // act
      final result = await remoteDataSource.attendanceToday(
        bodyAttendanceToday,
      );
      // assert
      verify(
        () => http.get(
          urlAttendanceToday,
          body: bodyAttendanceToday.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      );
      expect(result, isA<response_attendance_today.AttendanceTodayResponse>());
    });

    test('should throw a RedirectionException when the server error', () async {
      // arrange
      when(
        () => http.get(
          urlAttendanceToday,
          body: bodyAttendanceToday.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenThrow(RedirectionException(statusCode: 300, jsonBody: '{}'));
      // act
      final call = remoteDataSource.attendanceToday;
      // assert
      expect(
        () => call(bodyAttendanceToday),
        throwsA(isA<RedirectionException>()),
      );
    });

    test('should throw a ClientException when the server error', () async {
      // arrange
      when(
        () => http.get(
          urlAttendanceToday,
          body: bodyAttendanceToday.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenThrow(ClientException(statusCode: 400, jsonBody: '{}'));
      // act
      final call = remoteDataSource.attendanceToday;
      // assert
      expect(() => call(bodyAttendanceToday), throwsA(isA<ClientException>()));
    });

    test('should throw a ServerException when the server error', () async {
      // arrange
      when(
        () => http.get(
          urlAttendanceToday,
          body: bodyAttendanceToday.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenThrow(ServerException(statusCode: 500, jsonBody: '{}'));
      // act
      final call = remoteDataSource.attendanceToday;
      // assert
      expect(() => call(bodyAttendanceToday), throwsA(isA<ServerException>()));
    });

    test('should throw a TimeoutException when the server error', () async {
      // arrange
      when(
        () => http.get(
          urlAttendanceToday,
          body: bodyAttendanceToday.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenThrow(TimeoutException());
      // act
      final call = remoteDataSource.attendanceToday;
      // assert
      expect(() => call(bodyAttendanceToday), throwsA(isA<TimeoutException>()));
    });

    test(
      'should throw a UnauthorizedException when the server error',
      () async {
        // arrange
        when(
          () => http.get(
            urlAttendanceToday,
            body: bodyAttendanceToday.toMap(),
            cacheStrategy: AsyncOrCacheStrategy(),
          ),
        ).thenThrow(UnauthorizedException(statusCode: 401, jsonBody: '{}'));
        // act
        final call = remoteDataSource.attendanceToday;
        // assert
        expect(
          () => call(bodyAttendanceToday),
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
            urlAttendanceToday,
            body: bodyAttendanceToday.toMap(),
            cacheStrategy: AsyncOrCacheStrategy(),
          ),
        ).thenThrow(RefreshTokenException(statusCode: 401, jsonBody: '{}'));
        // act
        final call = remoteDataSource.attendanceToday;
        // assert
        expect(
          () => call(bodyAttendanceToday),
          throwsA(isA<RefreshTokenException>()),
        );
      },
    );

    test('should throw a NoInternetException when the server error', () async {
      // arrange
      when(
        () => http.get(
          urlAttendanceToday,
          body: bodyAttendanceToday.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenThrow(NoInternetException());
      // act
      final call = remoteDataSource.attendanceToday;
      // assert
      expect(
        () => call(bodyAttendanceToday),
        throwsA(isA<NoInternetException>()),
      );
    });
  });
}
