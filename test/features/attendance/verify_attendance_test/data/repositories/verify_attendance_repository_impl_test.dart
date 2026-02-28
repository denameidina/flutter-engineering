// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/datasources/verify_attendance_remote_data_source.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/repositories/verify_attendance_repository_impl.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/body/detail_company_body.dart'
    as body_detail_company;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/response/detail_company_response.dart'
    as response_detail_company;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/entities/detail_company_entity.dart'
    as entity_detail_company;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/body/attendance_today_body.dart'
    as body_attendance_today;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/response/attendance_today_response.dart'
    as response_attendance_today;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/entities/attendance_today_entity.dart'
    as entity_attendance_today;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/body/upload_file_body.dart'
    as body_upload_file;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/response/upload_file_response.dart'
    as response_upload_file;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/entities/upload_file_entity.dart'
    as entity_upload_file;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/body/attendance_check_in_body.dart'
    as body_attendance_check_in;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/response/attendance_check_in_response.dart'
    as response_attendance_check_in;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/entities/attendance_check_in_entity.dart'
    as entity_attendance_check_in;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/body/attendance_check_out_body.dart'
    as body_attendance_check_out;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/response/attendance_check_out_response.dart'
    as response_attendance_check_out;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/entities/attendance_check_out_entity.dart'
    as entity_attendance_check_out;
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:morpheme_http/morpheme_http.dart';

class MockRemoteDataSource extends Mock
    implements VerifyAttendanceRemoteDataSource {}

Future<void> main() async {
  late MockRemoteDataSource mockRemoteDatasource;
  late VerifyAttendanceRepositoryImpl repository;

  setUp(() {
    mockRemoteDatasource = MockRemoteDataSource();
    repository = VerifyAttendanceRepositoryImpl(
      remoteDataSource: mockRemoteDatasource,
    );
  });

  group('DetailCompany Api Repository', () {
    const bodyDetailCompany = body_detail_company.DetailCompanyBody(id: 'id');

    test(
      'should return response data when the call to remote data source is successful',
      () async {
        // arrange
        when(
          () => mockRemoteDatasource.detailCompany(bodyDetailCompany),
        ).thenAnswer(
          (_) async => response_detail_company.DetailCompanyResponse(),
        );
        // act
        final result = await repository.detailCompany(bodyDetailCompany);
        // assert
        verify(() => mockRemoteDatasource.detailCompany(bodyDetailCompany));
        expect(
          result,
          isA<
            Right<MorphemeFailure, entity_detail_company.DetailCompanyEntity>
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
          () => mockRemoteDatasource.detailCompany(bodyDetailCompany),
        ).thenThrow(exception);
        // act
        final result = await repository.detailCompany(bodyDetailCompany);
        // assert
        verify(() => mockRemoteDatasource.detailCompany(bodyDetailCompany));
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
          () => mockRemoteDatasource.detailCompany(bodyDetailCompany),
        ).thenThrow(exception);
        // act
        final result = await repository.detailCompany(bodyDetailCompany);
        // assert
        verify(() => mockRemoteDatasource.detailCompany(bodyDetailCompany));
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
          () => mockRemoteDatasource.detailCompany(bodyDetailCompany),
        ).thenThrow(exception);
        // act
        final result = await repository.detailCompany(bodyDetailCompany);
        // assert
        verify(() => mockRemoteDatasource.detailCompany(bodyDetailCompany));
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
          () => mockRemoteDatasource.detailCompany(bodyDetailCompany),
        ).thenThrow(exception);
        // act
        final result = await repository.detailCompany(bodyDetailCompany);
        // assert
        verify(() => mockRemoteDatasource.detailCompany(bodyDetailCompany));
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
          () => mockRemoteDatasource.detailCompany(bodyDetailCompany),
        ).thenThrow(exception);
        // act
        final result = await repository.detailCompany(bodyDetailCompany);
        // assert
        verify(() => mockRemoteDatasource.detailCompany(bodyDetailCompany));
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
          () => mockRemoteDatasource.detailCompany(bodyDetailCompany),
        ).thenThrow(exception);
        // act
        final result = await repository.detailCompany(bodyDetailCompany);
        // assert
        verify(() => mockRemoteDatasource.detailCompany(bodyDetailCompany));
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
          () => mockRemoteDatasource.detailCompany(bodyDetailCompany),
        ).thenThrow(exception);
        // act
        final result = await repository.detailCompany(bodyDetailCompany);
        // assert
        verify(() => mockRemoteDatasource.detailCompany(bodyDetailCompany));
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
          () => mockRemoteDatasource.detailCompany(bodyDetailCompany),
        ).thenThrow(exception);
        // act
        final result = await repository.detailCompany(bodyDetailCompany);
        // assert
        verify(() => mockRemoteDatasource.detailCompany(bodyDetailCompany));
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

  group('UploadFile Api Repository', () {
    const bodyUploadFile = body_upload_file.UploadFileBody(
      type: 'attendance/profile',
    );

    test(
      'should return response data when the call to remote data source is successful',
      () async {
        // arrange
        when(
          () => mockRemoteDatasource.uploadFile(bodyUploadFile),
        ).thenAnswer((_) async => response_upload_file.UploadFileResponse());
        // act
        final result = await repository.uploadFile(bodyUploadFile);
        // assert
        verify(() => mockRemoteDatasource.uploadFile(bodyUploadFile));
        expect(
          result,
          isA<Right<MorphemeFailure, entity_upload_file.UploadFileEntity>>(),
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
          () => mockRemoteDatasource.uploadFile(bodyUploadFile),
        ).thenThrow(exception);
        // act
        final result = await repository.uploadFile(bodyUploadFile);
        // assert
        verify(() => mockRemoteDatasource.uploadFile(bodyUploadFile));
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
          () => mockRemoteDatasource.uploadFile(bodyUploadFile),
        ).thenThrow(exception);
        // act
        final result = await repository.uploadFile(bodyUploadFile);
        // assert
        verify(() => mockRemoteDatasource.uploadFile(bodyUploadFile));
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
          () => mockRemoteDatasource.uploadFile(bodyUploadFile),
        ).thenThrow(exception);
        // act
        final result = await repository.uploadFile(bodyUploadFile);
        // assert
        verify(() => mockRemoteDatasource.uploadFile(bodyUploadFile));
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
          () => mockRemoteDatasource.uploadFile(bodyUploadFile),
        ).thenThrow(exception);
        // act
        final result = await repository.uploadFile(bodyUploadFile);
        // assert
        verify(() => mockRemoteDatasource.uploadFile(bodyUploadFile));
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
          () => mockRemoteDatasource.uploadFile(bodyUploadFile),
        ).thenThrow(exception);
        // act
        final result = await repository.uploadFile(bodyUploadFile);
        // assert
        verify(() => mockRemoteDatasource.uploadFile(bodyUploadFile));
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
          () => mockRemoteDatasource.uploadFile(bodyUploadFile),
        ).thenThrow(exception);
        // act
        final result = await repository.uploadFile(bodyUploadFile);
        // assert
        verify(() => mockRemoteDatasource.uploadFile(bodyUploadFile));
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
          () => mockRemoteDatasource.uploadFile(bodyUploadFile),
        ).thenThrow(exception);
        // act
        final result = await repository.uploadFile(bodyUploadFile);
        // assert
        verify(() => mockRemoteDatasource.uploadFile(bodyUploadFile));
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
          () => mockRemoteDatasource.uploadFile(bodyUploadFile),
        ).thenThrow(exception);
        // act
        final result = await repository.uploadFile(bodyUploadFile);
        // assert
        verify(() => mockRemoteDatasource.uploadFile(bodyUploadFile));
        expect(result, equals(Left(failure)));
      },
    );
  });

  group('AttendanceCheckIn Api Repository', () {
    const bodyAttendanceCheckIn =
        body_attendance_check_in.AttendanceCheckInBody(
          latitude: 0.0,
          longitude: 0.0,
          photo: 'string',
        );

    test(
      'should return response data when the call to remote data source is successful',
      () async {
        // arrange
        when(
          () => mockRemoteDatasource.attendanceCheckIn(bodyAttendanceCheckIn),
        ).thenAnswer(
          (_) async => response_attendance_check_in.AttendanceCheckInResponse(),
        );
        // act
        final result = await repository.attendanceCheckIn(
          bodyAttendanceCheckIn,
        );
        // assert
        verify(
          () => mockRemoteDatasource.attendanceCheckIn(bodyAttendanceCheckIn),
        );
        expect(
          result,
          isA<
            Right<
              MorphemeFailure,
              entity_attendance_check_in.AttendanceCheckInEntity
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
          () => mockRemoteDatasource.attendanceCheckIn(bodyAttendanceCheckIn),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceCheckIn(
          bodyAttendanceCheckIn,
        );
        // assert
        verify(
          () => mockRemoteDatasource.attendanceCheckIn(bodyAttendanceCheckIn),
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
          () => mockRemoteDatasource.attendanceCheckIn(bodyAttendanceCheckIn),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceCheckIn(
          bodyAttendanceCheckIn,
        );
        // assert
        verify(
          () => mockRemoteDatasource.attendanceCheckIn(bodyAttendanceCheckIn),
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
          () => mockRemoteDatasource.attendanceCheckIn(bodyAttendanceCheckIn),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceCheckIn(
          bodyAttendanceCheckIn,
        );
        // assert
        verify(
          () => mockRemoteDatasource.attendanceCheckIn(bodyAttendanceCheckIn),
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
          () => mockRemoteDatasource.attendanceCheckIn(bodyAttendanceCheckIn),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceCheckIn(
          bodyAttendanceCheckIn,
        );
        // assert
        verify(
          () => mockRemoteDatasource.attendanceCheckIn(bodyAttendanceCheckIn),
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
          () => mockRemoteDatasource.attendanceCheckIn(bodyAttendanceCheckIn),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceCheckIn(
          bodyAttendanceCheckIn,
        );
        // assert
        verify(
          () => mockRemoteDatasource.attendanceCheckIn(bodyAttendanceCheckIn),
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
          () => mockRemoteDatasource.attendanceCheckIn(bodyAttendanceCheckIn),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceCheckIn(
          bodyAttendanceCheckIn,
        );
        // assert
        verify(
          () => mockRemoteDatasource.attendanceCheckIn(bodyAttendanceCheckIn),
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
          () => mockRemoteDatasource.attendanceCheckIn(bodyAttendanceCheckIn),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceCheckIn(
          bodyAttendanceCheckIn,
        );
        // assert
        verify(
          () => mockRemoteDatasource.attendanceCheckIn(bodyAttendanceCheckIn),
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
          () => mockRemoteDatasource.attendanceCheckIn(bodyAttendanceCheckIn),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceCheckIn(
          bodyAttendanceCheckIn,
        );
        // assert
        verify(
          () => mockRemoteDatasource.attendanceCheckIn(bodyAttendanceCheckIn),
        );
        expect(result, equals(Left(failure)));
      },
    );
  });

  group('AttendanceCheckOut Api Repository', () {
    const bodyAttendanceCheckOut =
        body_attendance_check_out.AttendanceCheckOutBody(
          latitude: 0.0,
          longitude: 0.0,
          photo: 'string',
        );

    test(
      'should return response data when the call to remote data source is successful',
      () async {
        // arrange
        when(
          () => mockRemoteDatasource.attendanceCheckOut(bodyAttendanceCheckOut),
        ).thenAnswer(
          (_) async =>
              response_attendance_check_out.AttendanceCheckOutResponse(),
        );
        // act
        final result = await repository.attendanceCheckOut(
          bodyAttendanceCheckOut,
        );
        // assert
        verify(
          () => mockRemoteDatasource.attendanceCheckOut(bodyAttendanceCheckOut),
        );
        expect(
          result,
          isA<
            Right<
              MorphemeFailure,
              entity_attendance_check_out.AttendanceCheckOutEntity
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
          () => mockRemoteDatasource.attendanceCheckOut(bodyAttendanceCheckOut),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceCheckOut(
          bodyAttendanceCheckOut,
        );
        // assert
        verify(
          () => mockRemoteDatasource.attendanceCheckOut(bodyAttendanceCheckOut),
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
          () => mockRemoteDatasource.attendanceCheckOut(bodyAttendanceCheckOut),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceCheckOut(
          bodyAttendanceCheckOut,
        );
        // assert
        verify(
          () => mockRemoteDatasource.attendanceCheckOut(bodyAttendanceCheckOut),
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
          () => mockRemoteDatasource.attendanceCheckOut(bodyAttendanceCheckOut),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceCheckOut(
          bodyAttendanceCheckOut,
        );
        // assert
        verify(
          () => mockRemoteDatasource.attendanceCheckOut(bodyAttendanceCheckOut),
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
          () => mockRemoteDatasource.attendanceCheckOut(bodyAttendanceCheckOut),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceCheckOut(
          bodyAttendanceCheckOut,
        );
        // assert
        verify(
          () => mockRemoteDatasource.attendanceCheckOut(bodyAttendanceCheckOut),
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
          () => mockRemoteDatasource.attendanceCheckOut(bodyAttendanceCheckOut),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceCheckOut(
          bodyAttendanceCheckOut,
        );
        // assert
        verify(
          () => mockRemoteDatasource.attendanceCheckOut(bodyAttendanceCheckOut),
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
          () => mockRemoteDatasource.attendanceCheckOut(bodyAttendanceCheckOut),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceCheckOut(
          bodyAttendanceCheckOut,
        );
        // assert
        verify(
          () => mockRemoteDatasource.attendanceCheckOut(bodyAttendanceCheckOut),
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
          () => mockRemoteDatasource.attendanceCheckOut(bodyAttendanceCheckOut),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceCheckOut(
          bodyAttendanceCheckOut,
        );
        // assert
        verify(
          () => mockRemoteDatasource.attendanceCheckOut(bodyAttendanceCheckOut),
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
          () => mockRemoteDatasource.attendanceCheckOut(bodyAttendanceCheckOut),
        ).thenThrow(exception);
        // act
        final result = await repository.attendanceCheckOut(
          bodyAttendanceCheckOut,
        );
        // assert
        verify(
          () => mockRemoteDatasource.attendanceCheckOut(bodyAttendanceCheckOut),
        );
        expect(result, equals(Left(failure)));
      },
    );
  });
}
