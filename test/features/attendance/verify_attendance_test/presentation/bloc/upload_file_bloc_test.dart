// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/body/upload_file_body.dart'
    as body_upload_file;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/entities/upload_file_entity.dart'
    as entity_upload_file;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/usecases/upload_file_use_case.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/presentation/bloc/upload_file/upload_file_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:morpheme_http/morpheme_http.dart';

class MockUseCase extends Mock implements UploadFileUseCase {}

Future<void> main() async {
  late UploadFileBloc bloc;
  late MockUseCase mockUseCase;

  setUp(() {
    mockUseCase = MockUseCase();
    bloc = UploadFileBloc(useCase: mockUseCase);
  });

  tearDown(() {
    bloc.close();
  });

  test('initial state should be Initial', () {
    expect(bloc.state, equals(UploadFileInitial()));
  });

  group('UploadFile Bloc', () {
    const bodyUploadFile = body_upload_file.UploadFileBody(
      type: 'attendance/profile',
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

    blocTest<UploadFileBloc, UploadFileState>(
      'should get data from the subject use case',
      setUp: () {
        when(
          () => mockUseCase(bodyUploadFile),
        ).thenAnswer((_) async => Right(entity_upload_file.UploadFileEntity()));
      },
      verify: (bloc) {
        mockUseCase(bodyUploadFile);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchUploadFile(bodyUploadFile)),
    );

    blocTest<UploadFileBloc, UploadFileState>(
      'should emit [Loading, Success] when data is gotten successfully',
      setUp: () {
        when(
          () => mockUseCase(bodyUploadFile),
        ).thenAnswer((_) async => Right(entity_upload_file.UploadFileEntity()));
      },
      verify: (bloc) {
        mockUseCase(bodyUploadFile);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchUploadFile(bodyUploadFile)),
      expect: () => [
        UploadFileLoading(bodyUploadFile, null, null),
        UploadFileSuccess(
          bodyUploadFile,
          null,
          entity_upload_file.UploadFileEntity(),
          null,
        ),
      ],
    );

    blocTest<UploadFileBloc, UploadFileState>(
      'should emit [Loading, Failed] when getting timeout failed',
      setUp: () {
        when(
          () => mockUseCase(bodyUploadFile),
        ).thenAnswer((_) async => Left(timeoutFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyUploadFile);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchUploadFile(bodyUploadFile)),
      expect: () => [
        UploadFileLoading(bodyUploadFile, null, null),
        UploadFileFailed(bodyUploadFile, null, timeoutFailed, null),
      ],
    );

    blocTest<UploadFileBloc, UploadFileState>(
      'should emit [Loading, Failed] when getting unauthorized failed',
      setUp: () {
        when(
          () => mockUseCase(bodyUploadFile),
        ).thenAnswer((_) async => Left(unauthorizedFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyUploadFile);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchUploadFile(bodyUploadFile)),
      expect: () => [
        UploadFileLoading(bodyUploadFile, null, null),
        UploadFileFailed(bodyUploadFile, null, unauthorizedFailed, null),
      ],
    );

    blocTest<UploadFileBloc, UploadFileState>(
      'should emit [Loading, Failed] when getting internal failed',
      setUp: () {
        when(
          () => mockUseCase(bodyUploadFile),
        ).thenAnswer((_) async => Left(internalFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyUploadFile);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchUploadFile(bodyUploadFile)),
      expect: () => [
        UploadFileLoading(bodyUploadFile, null, null),
        UploadFileFailed(bodyUploadFile, null, internalFailed, null),
      ],
    );

    blocTest<UploadFileBloc, UploadFileState>(
      'should emit [Loading, Failed] when getting redirection failed',
      setUp: () {
        when(
          () => mockUseCase(bodyUploadFile),
        ).thenAnswer((_) async => Left(redirectionFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyUploadFile);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchUploadFile(bodyUploadFile)),
      expect: () => [
        UploadFileLoading(bodyUploadFile, null, null),
        UploadFileFailed(bodyUploadFile, null, redirectionFailed, null),
      ],
    );

    blocTest<UploadFileBloc, UploadFileState>(
      'should emit [Loading, Failed] when getting client failed',
      setUp: () {
        when(
          () => mockUseCase(bodyUploadFile),
        ).thenAnswer((_) async => Left(clientFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyUploadFile);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchUploadFile(bodyUploadFile)),
      expect: () => [
        UploadFileLoading(bodyUploadFile, null, null),
        UploadFileFailed(bodyUploadFile, null, clientFailed, null),
      ],
    );

    blocTest<UploadFileBloc, UploadFileState>(
      'should emit [Loading, Failed] when getting server failed',
      setUp: () {
        when(
          () => mockUseCase(bodyUploadFile),
        ).thenAnswer((_) async => Left(serverFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyUploadFile);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchUploadFile(bodyUploadFile)),
      expect: () => [
        UploadFileLoading(bodyUploadFile, null, null),
        UploadFileFailed(bodyUploadFile, null, serverFailed, null),
      ],
    );
  });
}
