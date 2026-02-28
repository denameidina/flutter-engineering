// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:morpheme_flutter_lite/features/auth/register/data/models/body/register_body.dart'
    as body_register;
import 'package:morpheme_flutter_lite/features/auth/register/domain/entities/register_entity.dart'
    as entity_register;
import 'package:morpheme_flutter_lite/features/auth/register/domain/usecases/register_use_case.dart';
import 'package:morpheme_flutter_lite/features/auth/register/presentation/bloc/register/register_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:morpheme_http/morpheme_http.dart';

class MockUseCase extends Mock implements RegisterUseCase {}

Future<void> main() async {
  late RegisterBloc bloc;
  late MockUseCase mockUseCase;

  setUp(() {
    mockUseCase = MockUseCase();
    bloc = RegisterBloc(useCase: mockUseCase);
  });

  tearDown(() {
    bloc.close();
  });

  test('initial state should be Initial', () {
    expect(bloc.state, equals(RegisterInitial()));
  });

  group('Register Bloc', () {
    const bodyRegister = body_register.RegisterBody(
      companyId: 0,
      division: 'string',
      email: 'string',
      fullName: 'string',
      nip: 'string',
      password: 'string',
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

    blocTest<RegisterBloc, RegisterState>(
      'should get data from the subject use case',
      setUp: () {
        when(
          () => mockUseCase(bodyRegister),
        ).thenAnswer((_) async => Right(entity_register.RegisterEntity()));
      },
      verify: (bloc) {
        mockUseCase(bodyRegister);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchRegister(bodyRegister)),
    );

    blocTest<RegisterBloc, RegisterState>(
      'should emit [Loading, Success] when data is gotten successfully',
      setUp: () {
        when(
          () => mockUseCase(bodyRegister),
        ).thenAnswer((_) async => Right(entity_register.RegisterEntity()));
      },
      verify: (bloc) {
        mockUseCase(bodyRegister);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchRegister(bodyRegister)),
      expect: () => [
        RegisterLoading(bodyRegister, null, null),
        RegisterSuccess(
          bodyRegister,
          null,
          entity_register.RegisterEntity(),
          null,
        ),
      ],
    );

    blocTest<RegisterBloc, RegisterState>(
      'should emit [Loading, Failed] when getting timeout failed',
      setUp: () {
        when(
          () => mockUseCase(bodyRegister),
        ).thenAnswer((_) async => Left(timeoutFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyRegister);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchRegister(bodyRegister)),
      expect: () => [
        RegisterLoading(bodyRegister, null, null),
        RegisterFailed(bodyRegister, null, timeoutFailed, null),
      ],
    );

    blocTest<RegisterBloc, RegisterState>(
      'should emit [Loading, Failed] when getting unauthorized failed',
      setUp: () {
        when(
          () => mockUseCase(bodyRegister),
        ).thenAnswer((_) async => Left(unauthorizedFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyRegister);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchRegister(bodyRegister)),
      expect: () => [
        RegisterLoading(bodyRegister, null, null),
        RegisterFailed(bodyRegister, null, unauthorizedFailed, null),
      ],
    );

    blocTest<RegisterBloc, RegisterState>(
      'should emit [Loading, Failed] when getting internal failed',
      setUp: () {
        when(
          () => mockUseCase(bodyRegister),
        ).thenAnswer((_) async => Left(internalFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyRegister);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchRegister(bodyRegister)),
      expect: () => [
        RegisterLoading(bodyRegister, null, null),
        RegisterFailed(bodyRegister, null, internalFailed, null),
      ],
    );

    blocTest<RegisterBloc, RegisterState>(
      'should emit [Loading, Failed] when getting redirection failed',
      setUp: () {
        when(
          () => mockUseCase(bodyRegister),
        ).thenAnswer((_) async => Left(redirectionFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyRegister);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchRegister(bodyRegister)),
      expect: () => [
        RegisterLoading(bodyRegister, null, null),
        RegisterFailed(bodyRegister, null, redirectionFailed, null),
      ],
    );

    blocTest<RegisterBloc, RegisterState>(
      'should emit [Loading, Failed] when getting client failed',
      setUp: () {
        when(
          () => mockUseCase(bodyRegister),
        ).thenAnswer((_) async => Left(clientFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyRegister);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchRegister(bodyRegister)),
      expect: () => [
        RegisterLoading(bodyRegister, null, null),
        RegisterFailed(bodyRegister, null, clientFailed, null),
      ],
    );

    blocTest<RegisterBloc, RegisterState>(
      'should emit [Loading, Failed] when getting server failed',
      setUp: () {
        when(
          () => mockUseCase(bodyRegister),
        ).thenAnswer((_) async => Left(serverFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyRegister);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchRegister(bodyRegister)),
      expect: () => [
        RegisterLoading(bodyRegister, null, null),
        RegisterFailed(bodyRegister, null, serverFailed, null),
      ],
    );
  });
}
