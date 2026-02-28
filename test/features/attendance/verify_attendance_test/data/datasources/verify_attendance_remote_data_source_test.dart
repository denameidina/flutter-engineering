// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'dart:convert';

import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/datasources/verify_attendance_remote_data_source.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/body/detail_company_body.dart'
    as body_detail_company;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/response/detail_company_response.dart'
    as response_detail_company;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/body/attendance_today_body.dart'
    as body_attendance_today;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/response/attendance_today_response.dart'
    as response_attendance_today;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/body/upload_file_body.dart'
    as body_upload_file;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/response/upload_file_response.dart'
    as response_upload_file;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/body/attendance_check_in_body.dart'
    as body_attendance_check_in;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/response/attendance_check_in_response.dart'
    as response_attendance_check_in;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/body/attendance_check_out_body.dart'
    as body_attendance_check_out;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/response/attendance_check_out_response.dart'
    as response_attendance_check_out;
import 'package:morpheme_flutter_lite/core/endpoints/morpheme_endpoints.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:mocktail/mocktail.dart';
import 'package:morpheme_http/morpheme_http.dart';

class MockMorphemeHttp extends Mock implements MorphemeHttp {}

Future<void> main() async {
  initializeDateFormatting();

  late MockMorphemeHttp http;
  late VerifyAttendanceRemoteDataSource remoteDataSource;

  final urlDetailCompany = MorphemeEndpoints.detailCompany('id');
  const bodyDetailCompany = body_detail_company.DetailCompanyBody(id: 'id');
  final urlAttendanceToday = MorphemeEndpoints.attendanceToday;
  const bodyAttendanceToday = body_attendance_today.AttendanceTodayBody();
  final urlUploadFile = MorphemeEndpoints.uploadFile;
  const bodyUploadFile = body_upload_file.UploadFileBody(
    type: 'attendance/profile',
  );
  final urlAttendanceCheckIn = MorphemeEndpoints.attendanceCheckIn;
  const bodyAttendanceCheckIn = body_attendance_check_in.AttendanceCheckInBody(
    latitude: 0.0,
    longitude: 0.0,
    photo: 'string',
  );
  final urlAttendanceCheckOut = MorphemeEndpoints.attendanceCheckOut;
  const bodyAttendanceCheckOut =
      body_attendance_check_out.AttendanceCheckOutBody(
        latitude: 0.0,
        longitude: 0.0,
        photo: 'string',
      );

  setUp(() {
    http = MockMorphemeHttp();
    remoteDataSource = VerifyAttendanceRemoteDataSourceImpl(http: http);
  });

  group('DetailCompany Api Remote Data Source', () {
    test('should peform fetch & return response', () async {
      // arrange
      when(
        () => http.get(
          urlDetailCompany,
          body: bodyDetailCompany.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenAnswer((_) async => Response('{}', 200));
      // act
      final result = await remoteDataSource.detailCompany(bodyDetailCompany);
      // assert
      verify(
        () => http.get(
          urlDetailCompany,
          body: bodyDetailCompany.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      );
      expect(result, isA<response_detail_company.DetailCompanyResponse>());
    });

    test('should throw a RedirectionException when the server error', () async {
      // arrange
      when(
        () => http.get(
          urlDetailCompany,
          body: bodyDetailCompany.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenThrow(RedirectionException(statusCode: 300, jsonBody: '{}'));
      // act
      final call = remoteDataSource.detailCompany;
      // assert
      expect(
        () => call(bodyDetailCompany),
        throwsA(isA<RedirectionException>()),
      );
    });

    test('should throw a ClientException when the server error', () async {
      // arrange
      when(
        () => http.get(
          urlDetailCompany,
          body: bodyDetailCompany.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenThrow(ClientException(statusCode: 400, jsonBody: '{}'));
      // act
      final call = remoteDataSource.detailCompany;
      // assert
      expect(() => call(bodyDetailCompany), throwsA(isA<ClientException>()));
    });

    test('should throw a ServerException when the server error', () async {
      // arrange
      when(
        () => http.get(
          urlDetailCompany,
          body: bodyDetailCompany.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenThrow(ServerException(statusCode: 500, jsonBody: '{}'));
      // act
      final call = remoteDataSource.detailCompany;
      // assert
      expect(() => call(bodyDetailCompany), throwsA(isA<ServerException>()));
    });

    test('should throw a TimeoutException when the server error', () async {
      // arrange
      when(
        () => http.get(
          urlDetailCompany,
          body: bodyDetailCompany.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenThrow(TimeoutException());
      // act
      final call = remoteDataSource.detailCompany;
      // assert
      expect(() => call(bodyDetailCompany), throwsA(isA<TimeoutException>()));
    });

    test(
      'should throw a UnauthorizedException when the server error',
      () async {
        // arrange
        when(
          () => http.get(
            urlDetailCompany,
            body: bodyDetailCompany.toMap(),
            cacheStrategy: AsyncOrCacheStrategy(),
          ),
        ).thenThrow(UnauthorizedException(statusCode: 401, jsonBody: '{}'));
        // act
        final call = remoteDataSource.detailCompany;
        // assert
        expect(
          () => call(bodyDetailCompany),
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
            urlDetailCompany,
            body: bodyDetailCompany.toMap(),
            cacheStrategy: AsyncOrCacheStrategy(),
          ),
        ).thenThrow(RefreshTokenException(statusCode: 401, jsonBody: '{}'));
        // act
        final call = remoteDataSource.detailCompany;
        // assert
        expect(
          () => call(bodyDetailCompany),
          throwsA(isA<RefreshTokenException>()),
        );
      },
    );

    test('should throw a NoInternetException when the server error', () async {
      // arrange
      when(
        () => http.get(
          urlDetailCompany,
          body: bodyDetailCompany.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenThrow(NoInternetException());
      // act
      final call = remoteDataSource.detailCompany;
      // assert
      expect(
        () => call(bodyDetailCompany),
        throwsA(isA<NoInternetException>()),
      );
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

  group('UploadFile Api Remote Data Source', () {
    test('should peform fetch & return response', () async {
      // arrange
      when(
        () => http.postMultipart(
          urlUploadFile,
          body: bodyUploadFile.toMap().map(
            (key, value) => MapEntry(key, value.toString()),
          ),
        ),
      ).thenAnswer((_) async => Response('{}', 200));
      // act
      final result = await remoteDataSource.uploadFile(bodyUploadFile);
      // assert
      verify(
        () => http.postMultipart(
          urlUploadFile,
          body: bodyUploadFile.toMap().map(
            (key, value) => MapEntry(key, value.toString()),
          ),
        ),
      );
      expect(result, isA<response_upload_file.UploadFileResponse>());
    });

    test('should throw a RedirectionException when the server error', () async {
      // arrange
      when(
        () => http.postMultipart(
          urlUploadFile,
          body: bodyUploadFile.toMap().map(
            (key, value) => MapEntry(key, value.toString()),
          ),
        ),
      ).thenThrow(RedirectionException(statusCode: 300, jsonBody: '{}'));
      // act
      final call = remoteDataSource.uploadFile;
      // assert
      expect(() => call(bodyUploadFile), throwsA(isA<RedirectionException>()));
    });

    test('should throw a ClientException when the server error', () async {
      // arrange
      when(
        () => http.postMultipart(
          urlUploadFile,
          body: bodyUploadFile.toMap().map(
            (key, value) => MapEntry(key, value.toString()),
          ),
        ),
      ).thenThrow(ClientException(statusCode: 400, jsonBody: '{}'));
      // act
      final call = remoteDataSource.uploadFile;
      // assert
      expect(() => call(bodyUploadFile), throwsA(isA<ClientException>()));
    });

    test('should throw a ServerException when the server error', () async {
      // arrange
      when(
        () => http.postMultipart(
          urlUploadFile,
          body: bodyUploadFile.toMap().map(
            (key, value) => MapEntry(key, value.toString()),
          ),
        ),
      ).thenThrow(ServerException(statusCode: 500, jsonBody: '{}'));
      // act
      final call = remoteDataSource.uploadFile;
      // assert
      expect(() => call(bodyUploadFile), throwsA(isA<ServerException>()));
    });

    test('should throw a TimeoutException when the server error', () async {
      // arrange
      when(
        () => http.postMultipart(
          urlUploadFile,
          body: bodyUploadFile.toMap().map(
            (key, value) => MapEntry(key, value.toString()),
          ),
        ),
      ).thenThrow(TimeoutException());
      // act
      final call = remoteDataSource.uploadFile;
      // assert
      expect(() => call(bodyUploadFile), throwsA(isA<TimeoutException>()));
    });

    test(
      'should throw a UnauthorizedException when the server error',
      () async {
        // arrange
        when(
          () => http.postMultipart(
            urlUploadFile,
            body: bodyUploadFile.toMap().map(
              (key, value) => MapEntry(key, value.toString()),
            ),
          ),
        ).thenThrow(UnauthorizedException(statusCode: 401, jsonBody: '{}'));
        // act
        final call = remoteDataSource.uploadFile;
        // assert
        expect(
          () => call(bodyUploadFile),
          throwsA(isA<UnauthorizedException>()),
        );
      },
    );

    test(
      'should throw a RefreshTokenException when the server error',
      () async {
        // arrange
        when(
          () => http.postMultipart(
            urlUploadFile,
            body: bodyUploadFile.toMap().map(
              (key, value) => MapEntry(key, value.toString()),
            ),
          ),
        ).thenThrow(RefreshTokenException(statusCode: 401, jsonBody: '{}'));
        // act
        final call = remoteDataSource.uploadFile;
        // assert
        expect(
          () => call(bodyUploadFile),
          throwsA(isA<RefreshTokenException>()),
        );
      },
    );

    test('should throw a NoInternetException when the server error', () async {
      // arrange
      when(
        () => http.postMultipart(
          urlUploadFile,
          body: bodyUploadFile.toMap().map(
            (key, value) => MapEntry(key, value.toString()),
          ),
        ),
      ).thenThrow(NoInternetException());
      // act
      final call = remoteDataSource.uploadFile;
      // assert
      expect(() => call(bodyUploadFile), throwsA(isA<NoInternetException>()));
    });
  });

  group('AttendanceCheckIn Api Remote Data Source', () {
    test('should peform fetch & return response', () async {
      // arrange
      when(
        () => http.post(
          urlAttendanceCheckIn,
          body: bodyAttendanceCheckIn.toMap(),
          cacheStrategy: JustAsyncStrategy(),
        ),
      ).thenAnswer((_) async => Response('{}', 200));
      // act
      final result = await remoteDataSource.attendanceCheckIn(
        bodyAttendanceCheckIn,
      );
      // assert
      verify(
        () => http.post(
          urlAttendanceCheckIn,
          body: bodyAttendanceCheckIn.toMap(),
          cacheStrategy: JustAsyncStrategy(),
        ),
      );
      expect(
        result,
        isA<response_attendance_check_in.AttendanceCheckInResponse>(),
      );
    });

    test('should throw a RedirectionException when the server error', () async {
      // arrange
      when(
        () => http.post(
          urlAttendanceCheckIn,
          body: bodyAttendanceCheckIn.toMap(),
          cacheStrategy: JustAsyncStrategy(),
        ),
      ).thenThrow(RedirectionException(statusCode: 300, jsonBody: '{}'));
      // act
      final call = remoteDataSource.attendanceCheckIn;
      // assert
      expect(
        () => call(bodyAttendanceCheckIn),
        throwsA(isA<RedirectionException>()),
      );
    });

    test('should throw a ClientException when the server error', () async {
      // arrange
      when(
        () => http.post(
          urlAttendanceCheckIn,
          body: bodyAttendanceCheckIn.toMap(),
          cacheStrategy: JustAsyncStrategy(),
        ),
      ).thenThrow(ClientException(statusCode: 400, jsonBody: '{}'));
      // act
      final call = remoteDataSource.attendanceCheckIn;
      // assert
      expect(
        () => call(bodyAttendanceCheckIn),
        throwsA(isA<ClientException>()),
      );
    });

    test('should throw a ServerException when the server error', () async {
      // arrange
      when(
        () => http.post(
          urlAttendanceCheckIn,
          body: bodyAttendanceCheckIn.toMap(),
          cacheStrategy: JustAsyncStrategy(),
        ),
      ).thenThrow(ServerException(statusCode: 500, jsonBody: '{}'));
      // act
      final call = remoteDataSource.attendanceCheckIn;
      // assert
      expect(
        () => call(bodyAttendanceCheckIn),
        throwsA(isA<ServerException>()),
      );
    });

    test('should throw a TimeoutException when the server error', () async {
      // arrange
      when(
        () => http.post(
          urlAttendanceCheckIn,
          body: bodyAttendanceCheckIn.toMap(),
          cacheStrategy: JustAsyncStrategy(),
        ),
      ).thenThrow(TimeoutException());
      // act
      final call = remoteDataSource.attendanceCheckIn;
      // assert
      expect(
        () => call(bodyAttendanceCheckIn),
        throwsA(isA<TimeoutException>()),
      );
    });

    test(
      'should throw a UnauthorizedException when the server error',
      () async {
        // arrange
        when(
          () => http.post(
            urlAttendanceCheckIn,
            body: bodyAttendanceCheckIn.toMap(),
            cacheStrategy: JustAsyncStrategy(),
          ),
        ).thenThrow(UnauthorizedException(statusCode: 401, jsonBody: '{}'));
        // act
        final call = remoteDataSource.attendanceCheckIn;
        // assert
        expect(
          () => call(bodyAttendanceCheckIn),
          throwsA(isA<UnauthorizedException>()),
        );
      },
    );

    test(
      'should throw a RefreshTokenException when the server error',
      () async {
        // arrange
        when(
          () => http.post(
            urlAttendanceCheckIn,
            body: bodyAttendanceCheckIn.toMap(),
            cacheStrategy: JustAsyncStrategy(),
          ),
        ).thenThrow(RefreshTokenException(statusCode: 401, jsonBody: '{}'));
        // act
        final call = remoteDataSource.attendanceCheckIn;
        // assert
        expect(
          () => call(bodyAttendanceCheckIn),
          throwsA(isA<RefreshTokenException>()),
        );
      },
    );

    test('should throw a NoInternetException when the server error', () async {
      // arrange
      when(
        () => http.post(
          urlAttendanceCheckIn,
          body: bodyAttendanceCheckIn.toMap(),
          cacheStrategy: JustAsyncStrategy(),
        ),
      ).thenThrow(NoInternetException());
      // act
      final call = remoteDataSource.attendanceCheckIn;
      // assert
      expect(
        () => call(bodyAttendanceCheckIn),
        throwsA(isA<NoInternetException>()),
      );
    });
  });

  group('AttendanceCheckOut Api Remote Data Source', () {
    test('should peform fetch & return response', () async {
      // arrange
      when(
        () => http.post(
          urlAttendanceCheckOut,
          body: bodyAttendanceCheckOut.toMap(),
          cacheStrategy: JustAsyncStrategy(),
        ),
      ).thenAnswer((_) async => Response('{}', 200));
      // act
      final result = await remoteDataSource.attendanceCheckOut(
        bodyAttendanceCheckOut,
      );
      // assert
      verify(
        () => http.post(
          urlAttendanceCheckOut,
          body: bodyAttendanceCheckOut.toMap(),
          cacheStrategy: JustAsyncStrategy(),
        ),
      );
      expect(
        result,
        isA<response_attendance_check_out.AttendanceCheckOutResponse>(),
      );
    });

    test('should throw a RedirectionException when the server error', () async {
      // arrange
      when(
        () => http.post(
          urlAttendanceCheckOut,
          body: bodyAttendanceCheckOut.toMap(),
          cacheStrategy: JustAsyncStrategy(),
        ),
      ).thenThrow(RedirectionException(statusCode: 300, jsonBody: '{}'));
      // act
      final call = remoteDataSource.attendanceCheckOut;
      // assert
      expect(
        () => call(bodyAttendanceCheckOut),
        throwsA(isA<RedirectionException>()),
      );
    });

    test('should throw a ClientException when the server error', () async {
      // arrange
      when(
        () => http.post(
          urlAttendanceCheckOut,
          body: bodyAttendanceCheckOut.toMap(),
          cacheStrategy: JustAsyncStrategy(),
        ),
      ).thenThrow(ClientException(statusCode: 400, jsonBody: '{}'));
      // act
      final call = remoteDataSource.attendanceCheckOut;
      // assert
      expect(
        () => call(bodyAttendanceCheckOut),
        throwsA(isA<ClientException>()),
      );
    });

    test('should throw a ServerException when the server error', () async {
      // arrange
      when(
        () => http.post(
          urlAttendanceCheckOut,
          body: bodyAttendanceCheckOut.toMap(),
          cacheStrategy: JustAsyncStrategy(),
        ),
      ).thenThrow(ServerException(statusCode: 500, jsonBody: '{}'));
      // act
      final call = remoteDataSource.attendanceCheckOut;
      // assert
      expect(
        () => call(bodyAttendanceCheckOut),
        throwsA(isA<ServerException>()),
      );
    });

    test('should throw a TimeoutException when the server error', () async {
      // arrange
      when(
        () => http.post(
          urlAttendanceCheckOut,
          body: bodyAttendanceCheckOut.toMap(),
          cacheStrategy: JustAsyncStrategy(),
        ),
      ).thenThrow(TimeoutException());
      // act
      final call = remoteDataSource.attendanceCheckOut;
      // assert
      expect(
        () => call(bodyAttendanceCheckOut),
        throwsA(isA<TimeoutException>()),
      );
    });

    test(
      'should throw a UnauthorizedException when the server error',
      () async {
        // arrange
        when(
          () => http.post(
            urlAttendanceCheckOut,
            body: bodyAttendanceCheckOut.toMap(),
            cacheStrategy: JustAsyncStrategy(),
          ),
        ).thenThrow(UnauthorizedException(statusCode: 401, jsonBody: '{}'));
        // act
        final call = remoteDataSource.attendanceCheckOut;
        // assert
        expect(
          () => call(bodyAttendanceCheckOut),
          throwsA(isA<UnauthorizedException>()),
        );
      },
    );

    test(
      'should throw a RefreshTokenException when the server error',
      () async {
        // arrange
        when(
          () => http.post(
            urlAttendanceCheckOut,
            body: bodyAttendanceCheckOut.toMap(),
            cacheStrategy: JustAsyncStrategy(),
          ),
        ).thenThrow(RefreshTokenException(statusCode: 401, jsonBody: '{}'));
        // act
        final call = remoteDataSource.attendanceCheckOut;
        // assert
        expect(
          () => call(bodyAttendanceCheckOut),
          throwsA(isA<RefreshTokenException>()),
        );
      },
    );

    test('should throw a NoInternetException when the server error', () async {
      // arrange
      when(
        () => http.post(
          urlAttendanceCheckOut,
          body: bodyAttendanceCheckOut.toMap(),
          cacheStrategy: JustAsyncStrategy(),
        ),
      ).thenThrow(NoInternetException());
      // act
      final call = remoteDataSource.attendanceCheckOut;
      // assert
      expect(
        () => call(bodyAttendanceCheckOut),
        throwsA(isA<NoInternetException>()),
      );
    });
  });
}
