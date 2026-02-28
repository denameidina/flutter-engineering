// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/body/attendance_check_in_body.dart'
    as body_attendance_check_in;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/entities/attendance_check_in_entity.dart'
    as entity_attendance_check_in;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/usecases/attendance_check_in_use_case.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/presentation/bloc/attendance_check_in/attendance_check_in_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:morpheme_http/morpheme_http.dart';

class MockUseCase extends Mock implements AttendanceCheckInUseCase {}

Future<void> main() async {
  late AttendanceCheckInBloc bloc;
  late MockUseCase mockUseCase;

  setUp(() {
    mockUseCase = MockUseCase();
    bloc = AttendanceCheckInBloc(useCase: mockUseCase);
  });

  tearDown(() {
    bloc.close();
  });

  test('initial state should be Initial', () {
    expect(bloc.state, equals(AttendanceCheckInInitial()));
  });

  group('AttendanceCheckIn Bloc', () {
    const bodyAttendanceCheckIn =
        body_attendance_check_in.AttendanceCheckInBody(
          latitude: 0.0,
          longitude: 0.0,
          photo: 'string',
        );

    const timeoutFailed = TimeoutFailure('TimoutFailure');
    const internalFailed = InternalFailure('InternalFailure');

    const redirectionFailed = RedirectionFailure(
      'RedirectionFailure',
      statusCode: 300,
      jsonBody: '{}',
    );

    const clientFailed = ClientFailure(
      'ClientFailure',
      statusCode: 400,
      jsonBody: '{}',
    );

    const serverFailed = ServerFailure(
      'ServerFailure',
      statusCode: 500,
      jsonBody: '{}',
    );

    const unauthorizedFailed = UnauthorizedFailure(
      'UnauthorizedFailure',
      statusCode: 401,
      jsonBody: '{}',
    );

    blocTest<AttendanceCheckInBloc, AttendanceCheckInState>(
      'should get data from the subject use case',
      setUp: () {
        when(() => mockUseCase(bodyAttendanceCheckIn)).thenAnswer(
          (_) async =>
              Right(entity_attendance_check_in.AttendanceCheckInEntity()),
        );
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceCheckIn);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceCheckIn(bodyAttendanceCheckIn)),
    );

    blocTest<AttendanceCheckInBloc, AttendanceCheckInState>(
      'should emit [Loading, Success] when data is gotten successfully',
      setUp: () {
        when(() => mockUseCase(bodyAttendanceCheckIn)).thenAnswer(
          (_) async =>
              Right(entity_attendance_check_in.AttendanceCheckInEntity()),
        );
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceCheckIn);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceCheckIn(bodyAttendanceCheckIn)),
      expect: () => [
        AttendanceCheckInLoading(bodyAttendanceCheckIn, null, null),
        AttendanceCheckInSuccess(
          bodyAttendanceCheckIn,
          null,
          entity_attendance_check_in.AttendanceCheckInEntity(),
          null,
        ),
      ],
    );

    blocTest<AttendanceCheckInBloc, AttendanceCheckInState>(
      'should emit [Loading, Failed] when getting timeout failed',
      setUp: () {
        when(
          () => mockUseCase(bodyAttendanceCheckIn),
        ).thenAnswer((_) async => Left(timeoutFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceCheckIn);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceCheckIn(bodyAttendanceCheckIn)),
      expect: () => [
        AttendanceCheckInLoading(bodyAttendanceCheckIn, null, null),
        AttendanceCheckInFailed(
          bodyAttendanceCheckIn,
          null,
          timeoutFailed,
          null,
        ),
      ],
    );

    blocTest<AttendanceCheckInBloc, AttendanceCheckInState>(
      'should emit [Loading, Failed] when getting unauthorized failed',
      setUp: () {
        when(
          () => mockUseCase(bodyAttendanceCheckIn),
        ).thenAnswer((_) async => Left(unauthorizedFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceCheckIn);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceCheckIn(bodyAttendanceCheckIn)),
      expect: () => [
        AttendanceCheckInLoading(bodyAttendanceCheckIn, null, null),
        AttendanceCheckInFailed(
          bodyAttendanceCheckIn,
          null,
          unauthorizedFailed,
          null,
        ),
      ],
    );

    blocTest<AttendanceCheckInBloc, AttendanceCheckInState>(
      'should emit [Loading, Failed] when getting internal failed',
      setUp: () {
        when(
          () => mockUseCase(bodyAttendanceCheckIn),
        ).thenAnswer((_) async => Left(internalFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceCheckIn);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceCheckIn(bodyAttendanceCheckIn)),
      expect: () => [
        AttendanceCheckInLoading(bodyAttendanceCheckIn, null, null),
        AttendanceCheckInFailed(
          bodyAttendanceCheckIn,
          null,
          internalFailed,
          null,
        ),
      ],
    );

    blocTest<AttendanceCheckInBloc, AttendanceCheckInState>(
      'should emit [Loading, Failed] when getting redirection failed',
      setUp: () {
        when(
          () => mockUseCase(bodyAttendanceCheckIn),
        ).thenAnswer((_) async => Left(redirectionFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceCheckIn);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceCheckIn(bodyAttendanceCheckIn)),
      expect: () => [
        AttendanceCheckInLoading(bodyAttendanceCheckIn, null, null),
        AttendanceCheckInFailed(
          bodyAttendanceCheckIn,
          null,
          redirectionFailed,
          null,
        ),
      ],
    );

    blocTest<AttendanceCheckInBloc, AttendanceCheckInState>(
      'should emit [Loading, Failed] when getting client failed',
      setUp: () {
        when(
          () => mockUseCase(bodyAttendanceCheckIn),
        ).thenAnswer((_) async => Left(clientFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceCheckIn);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceCheckIn(bodyAttendanceCheckIn)),
      expect: () => [
        AttendanceCheckInLoading(bodyAttendanceCheckIn, null, null),
        AttendanceCheckInFailed(
          bodyAttendanceCheckIn,
          null,
          clientFailed,
          null,
        ),
      ],
    );

    blocTest<AttendanceCheckInBloc, AttendanceCheckInState>(
      'should emit [Loading, Failed] when getting server failed',
      setUp: () {
        when(
          () => mockUseCase(bodyAttendanceCheckIn),
        ).thenAnswer((_) async => Left(serverFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceCheckIn);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceCheckIn(bodyAttendanceCheckIn)),
      expect: () => [
        AttendanceCheckInLoading(bodyAttendanceCheckIn, null, null),
        AttendanceCheckInFailed(
          bodyAttendanceCheckIn,
          null,
          serverFailed,
          null,
        ),
      ],
    );
  });
}
