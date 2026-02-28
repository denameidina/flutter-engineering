// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:morpheme_flutter_lite/features/home/home/data/datasources/home_remote_data_source.dart';
import 'package:morpheme_flutter_lite/features/home/home/data/repositories/home_repository_impl.dart';
import 'package:morpheme_flutter_lite/features/home/home/data/models/body/profile_body.dart'
    as body_profile;
import 'package:morpheme_flutter_lite/features/home/home/data/models/response/profile_response.dart'
    as response_profile;
import 'package:morpheme_flutter_lite/features/home/home/domain/entities/profile_entity.dart'
    as entity_profile;
import 'package:morpheme_flutter_lite/features/home/home/data/models/body/attendance_today_body.dart'
    as body_attendance_today;
import 'package:morpheme_flutter_lite/features/home/home/data/models/response/attendance_today_response.dart'
    as response_attendance_today;
import 'package:morpheme_flutter_lite/features/home/home/domain/entities/attendance_today_entity.dart'
    as entity_attendance_today;
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:morpheme_http/morpheme_http.dart';

class MockRemoteDataSource extends Mock implements HomeRemoteDataSource {}

Future<void> main() async {
  late MockRemoteDataSource mockRemoteDatasource;
  late HomeRepositoryImpl repository;

  setUp(() {
    mockRemoteDatasource = MockRemoteDataSource();
    repository = HomeRepositoryImpl(remoteDataSource: mockRemoteDatasource);
  });

  group('Profile Api Repository', () {
    const bodyProfile = body_profile.ProfileBody();

    test(
      'should return response data when the call to remote data source is successful',
      () async {
        // arrange
        when(
          () => mockRemoteDatasource.profile(bodyProfile),
        ).thenAnswer((_) async => response_profile.ProfileResponse());
        // act
        final result = await repository.profile(bodyProfile);
        // assert
        verify(() => mockRemoteDatasource.profile(bodyProfile));
        expect(
          result,
          isA<Right<MorphemeFailure, entity_profile.ProfileEntity>>(),
        );
      },
    );

    test(
      'should return redirection exception when the call to remote data source is unsuccessful',
      () async {
        final exception = RedirectionException(statusCode: 300, jsonBody: '{}');
        final failure = RedirectionFailure(
          exception.toString(),
          statusCode: 300,
          jsonBody: '{}',
        );
        // arrange
        when(
          () => mockRemoteDatasource.profile(bodyProfile),
        ).thenThrow(exception);
        // act
        final result = await repository.profile(bodyProfile);
        // assert
        verify(() => mockRemoteDatasource.profile(bodyProfile));
        expect(result, equals(Left(failure)));
      },
    );

    test(
      'should return client failure when the call to remote data source is unsuccessful',
      () async {
        final exception = ClientException(statusCode: 400, jsonBody: '{}');
        final failure = ClientFailure(
          exception.toString(),
          statusCode: 400,
          jsonBody: '{}',
        );
        // arrange
        when(
          () => mockRemoteDatasource.profile(bodyProfile),
        ).thenThrow(exception);
        // act
        final result = await repository.profile(bodyProfile);
        // assert
        verify(() => mockRemoteDatasource.profile(bodyProfile));
        expect(result, equals(Left(failure)));
      },
    );

    test(
      'should return server failure when the call to remote data source is unsuccessful',
      () async {
        final exception = ServerException(statusCode: 500, jsonBody: '{}');
        final failure = ServerFailure(
          exception.toString(),
          statusCode: 500,
          jsonBody: '{}',
        );
        // arrange
        when(
          () => mockRemoteDatasource.profile(bodyProfile),
        ).thenThrow(exception);
        // act
        final result = await repository.profile(bodyProfile);
        // assert
        verify(() => mockRemoteDatasource.profile(bodyProfile));
        expect(result, equals(Left(failure)));
      },
    );

    test(
      'should return unauthorized failure when the call to remote data source is unsuccessful',
      () async {
        final exception = UnauthorizedException(
          statusCode: 401,
          jsonBody: '{}',
        );
        final failure = UnauthorizedFailure(
          exception.toString(),
          statusCode: 401,
          jsonBody: '{}',
        );
        // arrange
        when(
          () => mockRemoteDatasource.profile(bodyProfile),
        ).thenThrow(exception);
        // act
        final result = await repository.profile(bodyProfile);
        // assert
        verify(() => mockRemoteDatasource.profile(bodyProfile));
        expect(result, equals(Left(failure)));
      },
    );

    test(
      'should return timeout failure when the call to remote data source is unsuccessful',
      () async {
        final exception = TimeoutException();
        final failure = TimeoutFailure(exception.toString());
        // arrange
        when(
          () => mockRemoteDatasource.profile(bodyProfile),
        ).thenThrow(exception);
        // act
        final result = await repository.profile(bodyProfile);
        // assert
        verify(() => mockRemoteDatasource.profile(bodyProfile));
        expect(result, equals(Left(failure)));
      },
    );

    test(
      'should return internal failure when the call to remote data source is unsuccessful',
      () async {
        final exception = InternalException();
        final failure = InternalFailure(exception.toString());
        // arrange
        when(
          () => mockRemoteDatasource.profile(bodyProfile),
        ).thenThrow(exception);
        // act
        final result = await repository.profile(bodyProfile);
        // assert
        verify(() => mockRemoteDatasource.profile(bodyProfile));
        expect(result, equals(Left(failure)));
      },
    );

    test(
      'should return no internet failure when the call to remote data source is unsuccessful',
      () async {
        final exception = NoInternetException();
        final failure = NoInternetFailure(exception.toString());
        // arrange
        when(
          () => mockRemoteDatasource.profile(bodyProfile),
        ).thenThrow(exception);
        // act
        final result = await repository.profile(bodyProfile);
        // assert
        verify(() => mockRemoteDatasource.profile(bodyProfile));
        expect(result, equals(Left(failure)));
      },
    );

    test(
      'should return internal failure when the call to remote data source is unknown exception',
      () async {
        final exception = Exception('unknown');
        final failure = InternalFailure(exception.toString());
        // arrange
        when(
          () => mockRemoteDatasource.profile(bodyProfile),
        ).thenThrow(exception);
        // act
        final result = await repository.profile(bodyProfile);
        // assert
        verify(() => mockRemoteDatasource.profile(bodyProfile));
        expect(result, equals(Left(failure)));
      },
    );
  });

  group('AttendanceToday Api Repository', () {
    const bodyAttendanceToday = body_attendance_today.AttendanceTodayBody();

    test(
      'should return response data when the call to remote data source is successful',
      () async {
        // arrange
        when(
          () => mockRemoteDatasource.attendanceToday(bodyAttendanceToday),
        ).thenAnswer(
          (_) async => response_attendance_today.AttendanceTodayResponse(),
        );
        // act
        final result = await repository.attendanceToday(bodyAttendanceToday);
        // assert
        verify(() => mockRemoteDatasource.attendanceToday(bodyAttendanceToday));
        expect(
          result,
          isA<
            Right<
              MorphemeFailure,
              entity_attendance_today.AttendanceTodayEntity
            >
          >(),
        );
      },
    );

    test(
      'should return redirection exception when the call to remote data source is unsuccessful',
      () async {
        final exception = RedirectionException(statusCode: 300, jsonBody: '{}');
        final failure = RedirectionFailure(
          exception.toString(),
          statusCode: 300,
          jsonBody: '{}',
        );
        // arrange
        when(
          () => mockRemoteDatasource.attendanceToday(bodyAttendanceToday),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceToday(bodyAttendanceToday);
        // assert
        verify(() => mockRemoteDatasource.attendanceToday(bodyAttendanceToday));
        expect(result, equals(Left(failure)));
      },
    );

    test(
      'should return client failure when the call to remote data source is unsuccessful',
      () async {
        final exception = ClientException(statusCode: 400, jsonBody: '{}');
        final failure = ClientFailure(
          exception.toString(),
          statusCode: 400,
          jsonBody: '{}',
        );
        // arrange
        when(
          () => mockRemoteDatasource.attendanceToday(bodyAttendanceToday),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceToday(bodyAttendanceToday);
        // assert
        verify(() => mockRemoteDatasource.attendanceToday(bodyAttendanceToday));
        expect(result, equals(Left(failure)));
      },
    );

    test(
      'should return server failure when the call to remote data source is unsuccessful',
      () async {
        final exception = ServerException(statusCode: 500, jsonBody: '{}');
        final failure = ServerFailure(
          exception.toString(),
          statusCode: 500,
          jsonBody: '{}',
        );
        // arrange
        when(
          () => mockRemoteDatasource.attendanceToday(bodyAttendanceToday),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceToday(bodyAttendanceToday);
        // assert
        verify(() => mockRemoteDatasource.attendanceToday(bodyAttendanceToday));
        expect(result, equals(Left(failure)));
      },
    );

    test(
      'should return unauthorized failure when the call to remote data source is unsuccessful',
      () async {
        final exception = UnauthorizedException(
          statusCode: 401,
          jsonBody: '{}',
        );
        final failure = UnauthorizedFailure(
          exception.toString(),
          statusCode: 401,
          jsonBody: '{}',
        );
        // arrange
        when(
          () => mockRemoteDatasource.attendanceToday(bodyAttendanceToday),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceToday(bodyAttendanceToday);
        // assert
        verify(() => mockRemoteDatasource.attendanceToday(bodyAttendanceToday));
        expect(result, equals(Left(failure)));
      },
    );

    test(
      'should return timeout failure when the call to remote data source is unsuccessful',
      () async {
        final exception = TimeoutException();
        final failure = TimeoutFailure(exception.toString());
        // arrange
        when(
          () => mockRemoteDatasource.attendanceToday(bodyAttendanceToday),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceToday(bodyAttendanceToday);
        // assert
        verify(() => mockRemoteDatasource.attendanceToday(bodyAttendanceToday));
        expect(result, equals(Left(failure)));
      },
    );

    test(
      'should return internal failure when the call to remote data source is unsuccessful',
      () async {
        final exception = InternalException();
        final failure = InternalFailure(exception.toString());
        // arrange
        when(
          () => mockRemoteDatasource.attendanceToday(bodyAttendanceToday),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceToday(bodyAttendanceToday);
        // assert
        verify(() => mockRemoteDatasource.attendanceToday(bodyAttendanceToday));
        expect(result, equals(Left(failure)));
      },
    );

    test(
      'should return no internet failure when the call to remote data source is unsuccessful',
      () async {
        final exception = NoInternetException();
        final failure = NoInternetFailure(exception.toString());
        // arrange
        when(
          () => mockRemoteDatasource.attendanceToday(bodyAttendanceToday),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceToday(bodyAttendanceToday);
        // assert
        verify(() => mockRemoteDatasource.attendanceToday(bodyAttendanceToday));
        expect(result, equals(Left(failure)));
      },
    );

    test(
      'should return internal failure when the call to remote data source is unknown exception',
      () async {
        final exception = Exception('unknown');
        final failure = InternalFailure(exception.toString());
        // arrange
        when(
          () => mockRemoteDatasource.attendanceToday(bodyAttendanceToday),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceToday(bodyAttendanceToday);
        // assert
        verify(() => mockRemoteDatasource.attendanceToday(bodyAttendanceToday));
        expect(result, equals(Left(failure)));
      },
    );
  });
}
