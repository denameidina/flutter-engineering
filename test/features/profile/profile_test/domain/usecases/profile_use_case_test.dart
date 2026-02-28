// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:morpheme_flutter_lite/features/profile/profile/domain/repositories/profile_repository.dart';
import 'package:morpheme_flutter_lite/features/profile/profile/data/models/body/profile_body.dart'
    as body_profile;
import 'package:morpheme_flutter_lite/features/profile/profile/domain/entities/profile_entity.dart'
    as entity_profile;
import 'package:morpheme_flutter_lite/features/profile/profile/domain/usecases/profile_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:morpheme_http/morpheme_http.dart';

class MockRepository extends Mock implements ProfileRepository {}

Future<void> main() async {
  late ProfileUseCase usecase;
  late MockRepository mockRepository;

  setUp(() {
    mockRepository = MockRepository();
    usecase = ProfileUseCase(repository: mockRepository);
  });

  const bodyProfile = body_profile.ProfileBody();

  test('Should fetch entity for the body from the repository', () async {
    // arrange
    when(
      () => mockRepository.profile(bodyProfile),
    ).thenAnswer((_) async => Right(entity_profile.ProfileEntity()));
    // act
    final result = await usecase(bodyProfile);
    // assert
    expect(result, isA<Right<MorphemeFailure, entity_profile.ProfileEntity>>());
    verify(() => mockRepository.profile(bodyProfile));
    verifyNoMoreInteractions(mockRepository);
  });
}
