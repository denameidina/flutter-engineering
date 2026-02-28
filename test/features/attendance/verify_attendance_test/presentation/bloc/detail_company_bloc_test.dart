// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/body/detail_company_body.dart'
    as body_detail_company;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/entities/detail_company_entity.dart'
    as entity_detail_company;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/usecases/detail_company_use_case.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/presentation/bloc/detail_company/detail_company_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:morpheme_http/morpheme_http.dart';

class MockUseCase extends Mock implements DetailCompanyUseCase {}

Future<void> main() async {
  late DetailCompanyBloc bloc;
  late MockUseCase mockUseCase;

  setUp(() {
    mockUseCase = MockUseCase();
    bloc = DetailCompanyBloc(useCase: mockUseCase);
  });

  tearDown(() {
    bloc.close();
  });

  test('initial state should be Initial', () {
    expect(bloc.state, equals(DetailCompanyInitial()));
  });

  group('DetailCompany Bloc', () {
    const bodyDetailCompany = body_detail_company.DetailCompanyBody(id: 'id');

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

    blocTest<DetailCompanyBloc, DetailCompanyState>(
      'should get data from the subject use case',
      setUp: () {
        when(() => mockUseCase(bodyDetailCompany)).thenAnswer(
          (_) async => Right(entity_detail_company.DetailCompanyEntity()),
        );
      },
      verify: (bloc) {
        mockUseCase(bodyDetailCompany);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchDetailCompany(bodyDetailCompany)),
    );

    blocTest<DetailCompanyBloc, DetailCompanyState>(
      'should emit [Loading, Success] when data is gotten successfully',
      setUp: () {
        when(() => mockUseCase(bodyDetailCompany)).thenAnswer(
          (_) async => Right(entity_detail_company.DetailCompanyEntity()),
        );
      },
      verify: (bloc) {
        mockUseCase(bodyDetailCompany);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchDetailCompany(bodyDetailCompany)),
      expect: () => [
        DetailCompanyLoading(bodyDetailCompany, null, null),
        DetailCompanySuccess(
          bodyDetailCompany,
          null,
          entity_detail_company.DetailCompanyEntity(),
          null,
        ),
      ],
    );

    blocTest<DetailCompanyBloc, DetailCompanyState>(
      'should emit [Loading, Failed] when getting timeout failed',
      setUp: () {
        when(
          () => mockUseCase(bodyDetailCompany),
        ).thenAnswer((_) async => Left(timeoutFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyDetailCompany);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchDetailCompany(bodyDetailCompany)),
      expect: () => [
        DetailCompanyLoading(bodyDetailCompany, null, null),
        DetailCompanyFailed(bodyDetailCompany, null, timeoutFailed, null),
      ],
    );

    blocTest<DetailCompanyBloc, DetailCompanyState>(
      'should emit [Loading, Failed] when getting unauthorized failed',
      setUp: () {
        when(
          () => mockUseCase(bodyDetailCompany),
        ).thenAnswer((_) async => Left(unauthorizedFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyDetailCompany);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchDetailCompany(bodyDetailCompany)),
      expect: () => [
        DetailCompanyLoading(bodyDetailCompany, null, null),
        DetailCompanyFailed(bodyDetailCompany, null, unauthorizedFailed, null),
      ],
    );

    blocTest<DetailCompanyBloc, DetailCompanyState>(
      'should emit [Loading, Failed] when getting internal failed',
      setUp: () {
        when(
          () => mockUseCase(bodyDetailCompany),
        ).thenAnswer((_) async => Left(internalFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyDetailCompany);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchDetailCompany(bodyDetailCompany)),
      expect: () => [
        DetailCompanyLoading(bodyDetailCompany, null, null),
        DetailCompanyFailed(bodyDetailCompany, null, internalFailed, null),
      ],
    );

    blocTest<DetailCompanyBloc, DetailCompanyState>(
      'should emit [Loading, Failed] when getting redirection failed',
      setUp: () {
        when(
          () => mockUseCase(bodyDetailCompany),
        ).thenAnswer((_) async => Left(redirectionFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyDetailCompany);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchDetailCompany(bodyDetailCompany)),
      expect: () => [
        DetailCompanyLoading(bodyDetailCompany, null, null),
        DetailCompanyFailed(bodyDetailCompany, null, redirectionFailed, null),
      ],
    );

    blocTest<DetailCompanyBloc, DetailCompanyState>(
      'should emit [Loading, Failed] when getting client failed',
      setUp: () {
        when(
          () => mockUseCase(bodyDetailCompany),
        ).thenAnswer((_) async => Left(clientFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyDetailCompany);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchDetailCompany(bodyDetailCompany)),
      expect: () => [
        DetailCompanyLoading(bodyDetailCompany, null, null),
        DetailCompanyFailed(bodyDetailCompany, null, clientFailed, null),
      ],
    );

    blocTest<DetailCompanyBloc, DetailCompanyState>(
      'should emit [Loading, Failed] when getting server failed',
      setUp: () {
        when(
          () => mockUseCase(bodyDetailCompany),
        ).thenAnswer((_) async => Left(serverFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyDetailCompany);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchDetailCompany(bodyDetailCompany)),
      expect: () => [
        DetailCompanyLoading(bodyDetailCompany, null, null),
        DetailCompanyFailed(bodyDetailCompany, null, serverFailed, null),
      ],
    );
  });
}
