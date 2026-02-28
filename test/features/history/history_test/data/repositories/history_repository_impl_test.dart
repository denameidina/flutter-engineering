// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:morpheme_flutter_lite/features/history/history/data/datasources/history_remote_data_source.dart';
import 'package:morpheme_flutter_lite/features/history/history/data/repositories/history_repository_impl.dart';
import 'package:morpheme_flutter_lite/features/history/history/data/models/body/attendance_history_body.dart'
    as body_attendance_history;
import 'package:morpheme_flutter_lite/features/history/history/data/models/response/attendance_history_response.dart'
    as response_attendance_history;
import 'package:morpheme_flutter_lite/features/history/history/domain/entities/attendance_history_entity.dart'
    as entity_attendance_history;
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:morpheme_http/morpheme_http.dart';

class MockRemoteDataSource extends Mock implements HistoryRemoteDataSource {}

Future<void> main() async {
  late MockRemoteDataSource mockRemoteDatasource;
  late HistoryRepositoryImpl repository;

  setUp(() {
    mockRemoteDatasource = MockRemoteDataSource();
    repository = HistoryRepositoryImpl(remoteDataSource: mockRemoteDatasource);
  });

  group('AttendanceHistory Api Repository', () {
    const bodyAttendanceHistory = body_attendance_history.AttendanceHistoryBody(
      month: 0,
      year: 0,
      status: 'string',
    );

    test(
      'should return response data when the call to remote data source is successful',
      () async {
        // arrange
        when(
          () => mockRemoteDatasource.attendanceHistory(bodyAttendanceHistory),
        ).thenAnswer(
          (_) async => response_attendance_history.AttendanceHistoryResponse(),
        );
        // act
        final result = await repository.attendanceHistory(
          bodyAttendanceHistory,
        );
        // assert
        verify(
          () => mockRemoteDatasource.attendanceHistory(bodyAttendanceHistory),
        );
        expect(
          result,
          isA<
            Right<
              MorphemeFailure,
              entity_attendance_history.AttendanceHistoryEntity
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
          () => mockRemoteDatasource.attendanceHistory(bodyAttendanceHistory),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceHistory(
          bodyAttendanceHistory,
        );
        // assert
        verify(
          () => mockRemoteDatasource.attendanceHistory(bodyAttendanceHistory),
        );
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
          () => mockRemoteDatasource.attendanceHistory(bodyAttendanceHistory),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceHistory(
          bodyAttendanceHistory,
        );
        // assert
        verify(
          () => mockRemoteDatasource.attendanceHistory(bodyAttendanceHistory),
        );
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
          () => mockRemoteDatasource.attendanceHistory(bodyAttendanceHistory),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceHistory(
          bodyAttendanceHistory,
        );
        // assert
        verify(
          () => mockRemoteDatasource.attendanceHistory(bodyAttendanceHistory),
        );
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
          () => mockRemoteDatasource.attendanceHistory(bodyAttendanceHistory),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceHistory(
          bodyAttendanceHistory,
        );
        // assert
        verify(
          () => mockRemoteDatasource.attendanceHistory(bodyAttendanceHistory),
        );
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
          () => mockRemoteDatasource.attendanceHistory(bodyAttendanceHistory),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceHistory(
          bodyAttendanceHistory,
        );
        // assert
        verify(
          () => mockRemoteDatasource.attendanceHistory(bodyAttendanceHistory),
        );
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
          () => mockRemoteDatasource.attendanceHistory(bodyAttendanceHistory),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceHistory(
          bodyAttendanceHistory,
        );
        // assert
        verify(
          () => mockRemoteDatasource.attendanceHistory(bodyAttendanceHistory),
        );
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
          () => mockRemoteDatasource.attendanceHistory(bodyAttendanceHistory),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceHistory(
          bodyAttendanceHistory,
        );
        // assert
        verify(
          () => mockRemoteDatasource.attendanceHistory(bodyAttendanceHistory),
        );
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
          () => mockRemoteDatasource.attendanceHistory(bodyAttendanceHistory),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceHistory(
          bodyAttendanceHistory,
        );
        // assert
        verify(
          () => mockRemoteDatasource.attendanceHistory(bodyAttendanceHistory),
        );
        expect(result, equals(Left(failure)));
      },
    );
  });
}
