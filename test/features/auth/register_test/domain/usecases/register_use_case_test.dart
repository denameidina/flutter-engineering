// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:morpheme_flutter_lite/features/auth/register/domain/repositories/register_repository.dart';
import 'package:morpheme_flutter_lite/features/auth/register/data/models/body/register_body.dart'
    as body_register;
import 'package:morpheme_flutter_lite/features/auth/register/domain/entities/register_entity.dart'
    as entity_register;
import 'package:morpheme_flutter_lite/features/auth/register/domain/usecases/register_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:morpheme_http/morpheme_http.dart';

class MockRepository extends Mock implements RegisterRepository {}

Future<void> main() async {
  late RegisterUseCase usecase;
  late MockRepository mockRepository;

  setUp(() {
    mockRepository = MockRepository();
    usecase = RegisterUseCase(repository: mockRepository);
  });

  const bodyRegister = body_register.RegisterBody(
    companyId: 0,
    division: 'string',
    email: 'string',
    fullName: 'string',
    nip: 'string',
    password: 'string',
  );

  test('Should fetch entity for the body from the repository', () async {
    // arrange
    when(
      () => mockRepository.register(bodyRegister),
    ).thenAnswer((_) async => Right(entity_register.RegisterEntity()));
    // act
    final result = await usecase(bodyRegister);
    // assert
    expect(
      result,
      isA<Right<MorphemeFailure, entity_register.RegisterEntity>>(),
    );
    verify(() => mockRepository.register(bodyRegister));
    verifyNoMoreInteractions(mockRepository);
  });
}
