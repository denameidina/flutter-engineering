// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:morpheme_flutter_lite/features/auth/login/domain/repositories/login_repository.dart';
import 'package:morpheme_flutter_lite/features/auth/login/data/models/body/login_body.dart'
    as body_login;
import 'package:morpheme_flutter_lite/features/auth/login/domain/entities/login_entity.dart'
    as entity_login;
import 'package:morpheme_flutter_lite/features/auth/login/domain/usecases/login_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:morpheme_http/morpheme_http.dart';

class MockRepository extends Mock implements LoginRepository {}

Future<void> main() async {
  late LoginUseCase usecase;
  late MockRepository mockRepository;

  setUp(() {
    mockRepository = MockRepository();
    usecase = LoginUseCase(repository: mockRepository);
  });

  const bodyLogin = body_login.LoginBody(
    email: 'dena@morpheme.design',
    password: 'password',
  );

  test('Should fetch entity for the body from the repository', () async {
    // arrange
    when(
      () => mockRepository.login(bodyLogin),
    ).thenAnswer((_) async => Right(entity_login.LoginEntity()));
    // act
    final result = await usecase(bodyLogin);
    // assert
    expect(result, isA<Right<MorphemeFailure, entity_login.LoginEntity>>());
    verify(() => mockRepository.login(bodyLogin));
    verifyNoMoreInteractions(mockRepository);
  });
}
