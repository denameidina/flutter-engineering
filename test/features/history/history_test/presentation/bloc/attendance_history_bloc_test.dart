// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:morpheme_flutter_lite/features/history/history/data/models/body/attendance_history_body.dart'
    as body_attendance_history;
import 'package:morpheme_flutter_lite/features/history/history/domain/entities/attendance_history_entity.dart'
    as entity_attendance_history;
import 'package:morpheme_flutter_lite/features/history/history/domain/usecases/attendance_history_use_case.dart';
import 'package:morpheme_flutter_lite/features/history/history/presentation/bloc/attendance_history/attendance_history_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:morpheme_http/morpheme_http.dart';

class MockUseCase extends Mock implements AttendanceHistoryUseCase {}

Future<void> main() async {
  late AttendanceHistoryBloc bloc;
  late MockUseCase mockUseCase;

  setUp(() {
    mockUseCase = MockUseCase();
    bloc = AttendanceHistoryBloc(useCase: mockUseCase);
  });

  tearDown(() {
    bloc.close();
  });

  test('initial state should be Initial', () {
    expect(bloc.state, equals(AttendanceHistoryInitial()));
  });

  group('AttendanceHistory Bloc', () {
    const bodyAttendanceHistory = body_attendance_history.AttendanceHistoryBody(
      month: 0,
      year: 0,
      status: 'string',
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

    blocTest<AttendanceHistoryBloc, AttendanceHistoryState>(
      'should get data from the subject use case',
      setUp: () {
        when(() => mockUseCase(bodyAttendanceHistory)).thenAnswer(
          (_) async =>
              Right(entity_attendance_history.AttendanceHistoryEntity()),
        );
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceHistory);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceHistory(bodyAttendanceHistory)),
    );

    blocTest<AttendanceHistoryBloc, AttendanceHistoryState>(
      'should emit [Loading, Success] when data is gotten successfully',
      setUp: () {
        when(() => mockUseCase(bodyAttendanceHistory)).thenAnswer(
          (_) async =>
              Right(entity_attendance_history.AttendanceHistoryEntity()),
        );
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceHistory);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceHistory(bodyAttendanceHistory)),
      expect: () => [
        AttendanceHistoryLoading(bodyAttendanceHistory, null, null),
        AttendanceHistorySuccess(
          bodyAttendanceHistory,
          null,
          entity_attendance_history.AttendanceHistoryEntity(),
          null,
        ),
      ],
    );

    blocTest<AttendanceHistoryBloc, AttendanceHistoryState>(
      'should emit [Loading, Failed] when getting timeout failed',
      setUp: () {
        when(
          () => mockUseCase(bodyAttendanceHistory),
        ).thenAnswer((_) async => Left(timeoutFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceHistory);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceHistory(bodyAttendanceHistory)),
      expect: () => [
        AttendanceHistoryLoading(bodyAttendanceHistory, null, null),
        AttendanceHistoryFailed(
          bodyAttendanceHistory,
          null,
          timeoutFailed,
          null,
        ),
      ],
    );

    blocTest<AttendanceHistoryBloc, AttendanceHistoryState>(
      'should emit [Loading, Failed] when getting unauthorized failed',
      setUp: () {
        when(
          () => mockUseCase(bodyAttendanceHistory),
        ).thenAnswer((_) async => Left(unauthorizedFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceHistory);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceHistory(bodyAttendanceHistory)),
      expect: () => [
        AttendanceHistoryLoading(bodyAttendanceHistory, null, null),
        AttendanceHistoryFailed(
          bodyAttendanceHistory,
          null,
          unauthorizedFailed,
          null,
        ),
      ],
    );

    blocTest<AttendanceHistoryBloc, AttendanceHistoryState>(
      'should emit [Loading, Failed] when getting internal failed',
      setUp: () {
        when(
          () => mockUseCase(bodyAttendanceHistory),
        ).thenAnswer((_) async => Left(internalFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceHistory);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceHistory(bodyAttendanceHistory)),
      expect: () => [
        AttendanceHistoryLoading(bodyAttendanceHistory, null, null),
        AttendanceHistoryFailed(
          bodyAttendanceHistory,
          null,
          internalFailed,
          null,
        ),
      ],
    );

    blocTest<AttendanceHistoryBloc, AttendanceHistoryState>(
      'should emit [Loading, Failed] when getting redirection failed',
      setUp: () {
        when(
          () => mockUseCase(bodyAttendanceHistory),
        ).thenAnswer((_) async => Left(redirectionFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceHistory);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceHistory(bodyAttendanceHistory)),
      expect: () => [
        AttendanceHistoryLoading(bodyAttendanceHistory, null, null),
        AttendanceHistoryFailed(
          bodyAttendanceHistory,
          null,
          redirectionFailed,
          null,
        ),
      ],
    );

    blocTest<AttendanceHistoryBloc, AttendanceHistoryState>(
      'should emit [Loading, Failed] when getting client failed',
      setUp: () {
        when(
          () => mockUseCase(bodyAttendanceHistory),
        ).thenAnswer((_) async => Left(clientFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceHistory);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceHistory(bodyAttendanceHistory)),
      expect: () => [
        AttendanceHistoryLoading(bodyAttendanceHistory, null, null),
        AttendanceHistoryFailed(
          bodyAttendanceHistory,
          null,
          clientFailed,
          null,
        ),
      ],
    );

    blocTest<AttendanceHistoryBloc, AttendanceHistoryState>(
      'should emit [Loading, Failed] when getting server failed',
      setUp: () {
        when(
          () => mockUseCase(bodyAttendanceHistory),
        ).thenAnswer((_) async => Left(serverFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyAttendanceHistory);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchAttendanceHistory(bodyAttendanceHistory)),
      expect: () => [
        AttendanceHistoryLoading(bodyAttendanceHistory, null, null),
        AttendanceHistoryFailed(
          bodyAttendanceHistory,
          null,
          serverFailed,
          null,
        ),
      ],
    );
  });
}
