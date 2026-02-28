// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:morpheme_flutter_lite/features/auth/register/data/models/body/list_company_body.dart'
    as body_list_company;
import 'package:morpheme_flutter_lite/features/auth/register/domain/entities/list_company_entity.dart'
    as entity_list_company;
import 'package:morpheme_flutter_lite/features/auth/register/domain/usecases/list_company_use_case.dart';
import 'package:morpheme_flutter_lite/features/auth/register/presentation/bloc/list_company/list_company_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:morpheme_http/morpheme_http.dart';

class MockUseCase extends Mock implements ListCompanyUseCase {}

Future<void> main() async {
  late ListCompanyBloc bloc;
  late MockUseCase mockUseCase;

  setUp(() {
    mockUseCase = MockUseCase();
    bloc = ListCompanyBloc(useCase: mockUseCase);
  });

  tearDown(() {
    bloc.close();
  });

  test('initial state should be Initial', () {
    expect(bloc.state, equals(ListCompanyInitial()));
  });

  group('ListCompany Bloc', () {
    const bodyListCompany = body_list_company.ListCompanyBody();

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

    blocTest<ListCompanyBloc, ListCompanyState>(
      'should get data from the subject use case',
      setUp: () {
        when(() => mockUseCase(bodyListCompany)).thenAnswer(
          (_) async => Right(entity_list_company.ListCompanyEntity()),
        );
      },
      verify: (bloc) {
        mockUseCase(bodyListCompany);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchListCompany(bodyListCompany)),
    );

    blocTest<ListCompanyBloc, ListCompanyState>(
      'should emit [Loading, Success] when data is gotten successfully',
      setUp: () {
        when(() => mockUseCase(bodyListCompany)).thenAnswer(
          (_) async => Right(entity_list_company.ListCompanyEntity()),
        );
      },
      verify: (bloc) {
        mockUseCase(bodyListCompany);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchListCompany(bodyListCompany)),
      expect: () => [
        ListCompanyLoading(bodyListCompany, null, null),
        ListCompanySuccess(
          bodyListCompany,
          null,
          entity_list_company.ListCompanyEntity(),
          null,
        ),
      ],
    );

    blocTest<ListCompanyBloc, ListCompanyState>(
      'should emit [Loading, Failed] when getting timeout failed',
      setUp: () {
        when(
          () => mockUseCase(bodyListCompany),
        ).thenAnswer((_) async => Left(timeoutFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyListCompany);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchListCompany(bodyListCompany)),
      expect: () => [
        ListCompanyLoading(bodyListCompany, null, null),
        ListCompanyFailed(bodyListCompany, null, timeoutFailed, null),
      ],
    );

    blocTest<ListCompanyBloc, ListCompanyState>(
      'should emit [Loading, Failed] when getting unauthorized failed',
      setUp: () {
        when(
          () => mockUseCase(bodyListCompany),
        ).thenAnswer((_) async => Left(unauthorizedFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyListCompany);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchListCompany(bodyListCompany)),
      expect: () => [
        ListCompanyLoading(bodyListCompany, null, null),
        ListCompanyFailed(bodyListCompany, null, unauthorizedFailed, null),
      ],
    );

    blocTest<ListCompanyBloc, ListCompanyState>(
      'should emit [Loading, Failed] when getting internal failed',
      setUp: () {
        when(
          () => mockUseCase(bodyListCompany),
        ).thenAnswer((_) async => Left(internalFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyListCompany);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchListCompany(bodyListCompany)),
      expect: () => [
        ListCompanyLoading(bodyListCompany, null, null),
        ListCompanyFailed(bodyListCompany, null, internalFailed, null),
      ],
    );

    blocTest<ListCompanyBloc, ListCompanyState>(
      'should emit [Loading, Failed] when getting redirection failed',
      setUp: () {
        when(
          () => mockUseCase(bodyListCompany),
        ).thenAnswer((_) async => Left(redirectionFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyListCompany);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchListCompany(bodyListCompany)),
      expect: () => [
        ListCompanyLoading(bodyListCompany, null, null),
        ListCompanyFailed(bodyListCompany, null, redirectionFailed, null),
      ],
    );

    blocTest<ListCompanyBloc, ListCompanyState>(
      'should emit [Loading, Failed] when getting client failed',
      setUp: () {
        when(
          () => mockUseCase(bodyListCompany),
        ).thenAnswer((_) async => Left(clientFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyListCompany);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchListCompany(bodyListCompany)),
      expect: () => [
        ListCompanyLoading(bodyListCompany, null, null),
        ListCompanyFailed(bodyListCompany, null, clientFailed, null),
      ],
    );

    blocTest<ListCompanyBloc, ListCompanyState>(
      'should emit [Loading, Failed] when getting server failed',
      setUp: () {
        when(
          () => mockUseCase(bodyListCompany),
        ).thenAnswer((_) async => Left(serverFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyListCompany);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchListCompany(bodyListCompany)),
      expect: () => [
        ListCompanyLoading(bodyListCompany, null, null),
        ListCompanyFailed(bodyListCompany, null, serverFailed, null),
      ],
    );
  });
}
