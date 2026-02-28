// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:morpheme_flutter_lite/features/auth/register/domain/repositories/register_repository.dart';
import 'package:morpheme_flutter_lite/features/auth/register/data/models/body/list_company_body.dart'
    as body_list_company;
import 'package:morpheme_flutter_lite/features/auth/register/domain/entities/list_company_entity.dart'
    as entity_list_company;
import 'package:morpheme_flutter_lite/features/auth/register/domain/usecases/list_company_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:morpheme_http/morpheme_http.dart';

class MockRepository extends Mock implements RegisterRepository {}

Future<void> main() async {
  late ListCompanyUseCase usecase;
  late MockRepository mockRepository;

  setUp(() {
    mockRepository = MockRepository();
    usecase = ListCompanyUseCase(repository: mockRepository);
  });

  const bodyListCompany = body_list_company.ListCompanyBody();

  test('Should fetch entity for the body from the repository', () async {
    // arrange
    when(
      () => mockRepository.listCompany(bodyListCompany),
    ).thenAnswer((_) async => Right(entity_list_company.ListCompanyEntity()));
    // act
    final result = await usecase(bodyListCompany);
    // assert
    expect(
      result,
      isA<Right<MorphemeFailure, entity_list_company.ListCompanyEntity>>(),
    );
    verify(() => mockRepository.listCompany(bodyListCompany));
    verifyNoMoreInteractions(mockRepository);
  });
}
