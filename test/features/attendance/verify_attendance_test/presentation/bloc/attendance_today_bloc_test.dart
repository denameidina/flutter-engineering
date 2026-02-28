// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/body/attendance_today_body.dart'
    as body_attendance_today;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/entities/attendance_today_entity.dart'
    as entity_attendance_today;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/usecases/attendance_today_use_case.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/presentation/bloc/attendance_today/attendance_today_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:morpheme_http/morpheme_http.dart';

class MockUseCase extends Mock implements AttendanceTodayUseCase {}

Future<void> main() async {
  late AttendanceTodayBloc bloc;
  late MockUseCase mockUseCase;

  setUp(() {
    mockUseCase = MockUseCase();
    bloc = AttendanceTodayBloc(useCase: mockUseCase);
  });

  tearDown(() {
    bloc.close();
  });

  test('initial state should be Initial', () {
    expect(bloc.state, equals(AttendanceTodayInitial()));
  });

  group('AttendanceToday Bloc', () {
    const bodyAttendanceToday = body_attendance_today.AttendanceTodayBody();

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

    blocTest<AttendanceTodayBloc, AttendanceTodayState>(
      'should get data from the subject use case',
      setUp: () {
        when(() => mockUseCase(bodyAttendanceToday)).thenAnswer(
          (_) async => Right(entity_attendance_today.AttendanceTodayEntity()),
        );
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceToday);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceToday(bodyAttendanceToday)),
    );

    blocTest<AttendanceTodayBloc, AttendanceTodayState>(
      'should emit [Loading, Success] when data is gotten successfully',
      setUp: () {
        when(() => mockUseCase(bodyAttendanceToday)).thenAnswer(
          (_) async => Right(entity_attendance_today.AttendanceTodayEntity()),
        );
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceToday);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceToday(bodyAttendanceToday)),
      expect: () => [
        AttendanceTodayLoading(bodyAttendanceToday, null, null),
        AttendanceTodaySuccess(
          bodyAttendanceToday,
          null,
          entity_attendance_today.AttendanceTodayEntity(),
          null,
        ),
      ],
    );

    blocTest<AttendanceTodayBloc, AttendanceTodayState>(
      'should emit [Loading, Failed] when getting timeout failed',
      setUp: () {
        when(
          () => mockUseCase(bodyAttendanceToday),
        ).thenAnswer((_) async => Left(timeoutFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceToday);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceToday(bodyAttendanceToday)),
      expect: () => [
        AttendanceTodayLoading(bodyAttendanceToday, null, null),
        AttendanceTodayFailed(bodyAttendanceToday, null, timeoutFailed, null),
      ],
    );

    blocTest<AttendanceTodayBloc, AttendanceTodayState>(
      'should emit [Loading, Failed] when getting unauthorized failed',
      setUp: () {
        when(
          () => mockUseCase(bodyAttendanceToday),
        ).thenAnswer((_) async => Left(unauthorizedFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceToday);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceToday(bodyAttendanceToday)),
      expect: () => [
        AttendanceTodayLoading(bodyAttendanceToday, null, null),
        AttendanceTodayFailed(
          bodyAttendanceToday,
          null,
          unauthorizedFailed,
          null,
        ),
      ],
    );

    blocTest<AttendanceTodayBloc, AttendanceTodayState>(
      'should emit [Loading, Failed] when getting internal failed',
      setUp: () {
        when(
          () => mockUseCase(bodyAttendanceToday),
        ).thenAnswer((_) async => Left(internalFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceToday);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceToday(bodyAttendanceToday)),
      expect: () => [
        AttendanceTodayLoading(bodyAttendanceToday, null, null),
        AttendanceTodayFailed(bodyAttendanceToday, null, internalFailed, null),
      ],
    );

    blocTest<AttendanceTodayBloc, AttendanceTodayState>(
      'should emit [Loading, Failed] when getting redirection failed',
      setUp: () {
        when(
          () => mockUseCase(bodyAttendanceToday),
        ).thenAnswer((_) async => Left(redirectionFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceToday);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceToday(bodyAttendanceToday)),
      expect: () => [
        AttendanceTodayLoading(bodyAttendanceToday, null, null),
        AttendanceTodayFailed(
          bodyAttendanceToday,
          null,
          redirectionFailed,
          null,
        ),
      ],
    );

    blocTest<AttendanceTodayBloc, AttendanceTodayState>(
      'should emit [Loading, Failed] when getting client failed',
      setUp: () {
        when(
          () => mockUseCase(bodyAttendanceToday),
        ).thenAnswer((_) async => Left(clientFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceToday);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceToday(bodyAttendanceToday)),
      expect: () => [
        AttendanceTodayLoading(bodyAttendanceToday, null, null),
        AttendanceTodayFailed(bodyAttendanceToday, null, clientFailed, null),
      ],
    );

    blocTest<AttendanceTodayBloc, AttendanceTodayState>(
      'should emit [Loading, Failed] when getting server failed',
      setUp: () {
        when(
          () => mockUseCase(bodyAttendanceToday),
        ).thenAnswer((_) async => Left(serverFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceToday);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceToday(bodyAttendanceToday)),
      expect: () => [
        AttendanceTodayLoading(bodyAttendanceToday, null, null),
        AttendanceTodayFailed(bodyAttendanceToday, null, serverFailed, null),
      ],
    );
  });
}
