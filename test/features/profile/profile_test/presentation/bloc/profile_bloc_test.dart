// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:morpheme_flutter_lite/features/profile/profile/data/models/body/profile_body.dart'
    as body_profile;
import 'package:morpheme_flutter_lite/features/profile/profile/domain/entities/profile_entity.dart'
    as entity_profile;
import 'package:morpheme_flutter_lite/features/profile/profile/domain/usecases/profile_use_case.dart';
import 'package:morpheme_flutter_lite/features/profile/profile/presentation/bloc/profile/profile_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:morpheme_http/morpheme_http.dart';

class MockUseCase extends Mock implements ProfileUseCase {}

Future<void> main() async {
  late ProfileBloc bloc;
  late MockUseCase mockUseCase;

  setUp(() {
    mockUseCase = MockUseCase();
    bloc = ProfileBloc(useCase: mockUseCase);
  });

  tearDown(() {
    bloc.close();
  });

  test('initial state should be Initial', () {
    expect(bloc.state, equals(ProfileInitial()));
  });

  group('Profile Bloc', () {
    const bodyProfile = body_profile.ProfileBody();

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

    blocTest<ProfileBloc, ProfileState>(
      'should get data from the subject use case',
      setUp: () {
        when(
          () => mockUseCase(bodyProfile),
        ).thenAnswer((_) async => Right(entity_profile.ProfileEntity()));
      },
      verify: (bloc) {
        mockUseCase(bodyProfile);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchProfile(bodyProfile)),
    );

    blocTest<ProfileBloc, ProfileState>(
      'should emit [Loading, Success] when data is gotten successfully',
      setUp: () {
        when(
          () => mockUseCase(bodyProfile),
        ).thenAnswer((_) async => Right(entity_profile.ProfileEntity()));
      },
      verify: (bloc) {
        mockUseCase(bodyProfile);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchProfile(bodyProfile)),
      expect: () => [
        ProfileLoading(bodyProfile, null, null),
        ProfileSuccess(bodyProfile, null, entity_profile.ProfileEntity(), null),
      ],
    );

    blocTest<ProfileBloc, ProfileState>(
      'should emit [Loading, Failed] when getting timeout failed',
      setUp: () {
        when(
          () => mockUseCase(bodyProfile),
        ).thenAnswer((_) async => Left(timeoutFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyProfile);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchProfile(bodyProfile)),
      expect: () => [
        ProfileLoading(bodyProfile, null, null),
        ProfileFailed(bodyProfile, null, timeoutFailed, null),
      ],
    );

    blocTest<ProfileBloc, ProfileState>(
      'should emit [Loading, Failed] when getting unauthorized failed',
      setUp: () {
        when(
          () => mockUseCase(bodyProfile),
        ).thenAnswer((_) async => Left(unauthorizedFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyProfile);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchProfile(bodyProfile)),
      expect: () => [
        ProfileLoading(bodyProfile, null, null),
        ProfileFailed(bodyProfile, null, unauthorizedFailed, null),
      ],
    );

    blocTest<ProfileBloc, ProfileState>(
      'should emit [Loading, Failed] when getting internal failed',
      setUp: () {
        when(
          () => mockUseCase(bodyProfile),
        ).thenAnswer((_) async => Left(internalFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyProfile);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchProfile(bodyProfile)),
      expect: () => [
        ProfileLoading(bodyProfile, null, null),
        ProfileFailed(bodyProfile, null, internalFailed, null),
      ],
    );

    blocTest<ProfileBloc, ProfileState>(
      'should emit [Loading, Failed] when getting redirection failed',
      setUp: () {
        when(
          () => mockUseCase(bodyProfile),
        ).thenAnswer((_) async => Left(redirectionFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyProfile);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchProfile(bodyProfile)),
      expect: () => [
        ProfileLoading(bodyProfile, null, null),
        ProfileFailed(bodyProfile, null, redirectionFailed, null),
      ],
    );

    blocTest<ProfileBloc, ProfileState>(
      'should emit [Loading, Failed] when getting client failed',
      setUp: () {
        when(
          () => mockUseCase(bodyProfile),
        ).thenAnswer((_) async => Left(clientFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyProfile);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchProfile(bodyProfile)),
      expect: () => [
        ProfileLoading(bodyProfile, null, null),
        ProfileFailed(bodyProfile, null, clientFailed, null),
      ],
    );

    blocTest<ProfileBloc, ProfileState>(
      'should emit [Loading, Failed] when getting server failed',
      setUp: () {
        when(
          () => mockUseCase(bodyProfile),
        ).thenAnswer((_) async => Left(serverFailed));
      },
      verify: (bloc) {
        mockUseCase(bodyProfile);
      },
      build: () => bloc,
      act: (bloc) => bloc.add(FetchProfile(bodyProfile)),
      expect: () => [
        ProfileLoading(bodyProfile, null, null),
        ProfileFailed(bodyProfile, null, serverFailed, null),
      ],
    );
  });
}
