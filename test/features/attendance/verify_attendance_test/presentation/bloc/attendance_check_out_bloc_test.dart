// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/body/attendance_check_out_body.dart'
    as body_attendance_check_out;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/entities/attendance_check_out_entity.dart'
    as entity_attendance_check_out;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/usecases/attendance_check_out_use_case.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/presentation/bloc/attendance_check_out/attendance_check_out_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:morpheme_http/morpheme_http.dart';

class MockUseCase extends Mock implements AttendanceCheckOutUseCase {}

Future<void> main() async {
  late AttendanceCheckOutBloc bloc;
  late MockUseCase mockUseCase;

  setUp(() {
    mockUseCase = MockUseCase();
    bloc = AttendanceCheckOutBloc(useCase: mockUseCase);
  });

  tearDown(() {
    bloc.close();
  });

  test('initial state should be Initial', () {
    expect(bloc.state, equals(AttendanceCheckOutInitial()));
  });

  group('AttendanceCheckOut Bloc', () {
    const bodyAttendanceCheckOut =
        body_attendance_check_out.AttendanceCheckOutBody(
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

    blocTest<AttendanceCheckOutBloc, AttendanceCheckOutState>(
      'should get data from the subject use case',
      setUp: () {
        when(() => mockUseCase(bodyAttendanceCheckOut)).thenAnswer(
          (_) async =>
              Right(entity_attendance_check_out.AttendanceCheckOutEntity()),
        );
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceCheckOut);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceCheckOut(bodyAttendanceCheckOut)),
    );

    blocTest<AttendanceCheckOutBloc, AttendanceCheckOutState>(
      'should emit [Loading, Success] when data is gotten successfully',
      setUp: () {
        when(() => mockUseCase(bodyAttendanceCheckOut)).thenAnswer(
          (_) async =>
              Right(entity_attendance_check_out.AttendanceCheckOutEntity()),
        );
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceCheckOut);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceCheckOut(bodyAttendanceCheckOut)),
      expect: () => [
        AttendanceCheckOutLoading(bodyAttendanceCheckOut, null, null),
        AttendanceCheckOutSuccess(
          bodyAttendanceCheckOut,
          null,
          entity_attendance_check_out.AttendanceCheckOutEntity(),
          null,
        ),
      ],
    );

    blocTest<AttendanceCheckOutBloc, AttendanceCheckOutState>(
      'should emit [Loading, Failed] when getting timeout failed',
      setUp: () {
        when(
          () => mockUseCase(bodyAttendanceCheckOut),
        ).thenAnswer((_) async => Left(timeoutFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceCheckOut);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceCheckOut(bodyAttendanceCheckOut)),
      expect: () => [
        AttendanceCheckOutLoading(bodyAttendanceCheckOut, null, null),
        AttendanceCheckOutFailed(
          bodyAttendanceCheckOut,
          null,
          timeoutFailed,
          null,
        ),
      ],
    );

    blocTest<AttendanceCheckOutBloc, AttendanceCheckOutState>(
      'should emit [Loading, Failed] when getting unauthorized failed',
      setUp: () {
        when(
          () => mockUseCase(bodyAttendanceCheckOut),
        ).thenAnswer((_) async => Left(unauthorizedFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceCheckOut);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceCheckOut(bodyAttendanceCheckOut)),
      expect: () => [
        AttendanceCheckOutLoading(bodyAttendanceCheckOut, null, null),
        AttendanceCheckOutFailed(
          bodyAttendanceCheckOut,
          null,
          unauthorizedFailed,
          null,
        ),
      ],
    );

    blocTest<AttendanceCheckOutBloc, AttendanceCheckOutState>(
      'should emit [Loading, Failed] when getting internal failed',
      setUp: () {
        when(
          () => mockUseCase(bodyAttendanceCheckOut),
        ).thenAnswer((_) async => Left(internalFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceCheckOut);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceCheckOut(bodyAttendanceCheckOut)),
      expect: () => [
        AttendanceCheckOutLoading(bodyAttendanceCheckOut, null, null),
        AttendanceCheckOutFailed(
          bodyAttendanceCheckOut,
          null,
          internalFailed,
          null,
        ),
      ],
    );

    blocTest<AttendanceCheckOutBloc, AttendanceCheckOutState>(
      'should emit [Loading, Failed] when getting redirection failed',
      setUp: () {
        when(
          () => mockUseCase(bodyAttendanceCheckOut),
        ).thenAnswer((_) async => Left(redirectionFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceCheckOut);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceCheckOut(bodyAttendanceCheckOut)),
      expect: () => [
        AttendanceCheckOutLoading(bodyAttendanceCheckOut, null, null),
        AttendanceCheckOutFailed(
          bodyAttendanceCheckOut,
          null,
          redirectionFailed,
          null,
        ),
      ],
    );

    blocTest<AttendanceCheckOutBloc, AttendanceCheckOutState>(
      'should emit [Loading, Failed] when getting client failed',
      setUp: () {
        when(
          () => mockUseCase(bodyAttendanceCheckOut),
        ).thenAnswer((_) async => Left(clientFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceCheckOut);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceCheckOut(bodyAttendanceCheckOut)),
      expect: () => [
        AttendanceCheckOutLoading(bodyAttendanceCheckOut, null, null),
        AttendanceCheckOutFailed(
          bodyAttendanceCheckOut,
          null,
          clientFailed,
          null,
        ),
      ],
    );

    blocTest<AttendanceCheckOutBloc, AttendanceCheckOutState>(
      'should emit [Loading, Failed] when getting server failed',
      setUp: () {
        when(
          () => mockUseCase(bodyAttendanceCheckOut),
        ).thenAnswer((_) async => Left(serverFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceCheckOut);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceCheckOut(bodyAttendanceCheckOut)),
      expect: () => [
        AttendanceCheckOutLoading(bodyAttendanceCheckOut, null, null),
        AttendanceCheckOutFailed(
          bodyAttendanceCheckOut,
          null,
          serverFailed,
          null,
        ),
      ],
    );
  });
}
