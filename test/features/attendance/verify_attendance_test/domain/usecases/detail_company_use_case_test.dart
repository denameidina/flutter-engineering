// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/repositories/verify_attendance_repository.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/body/detail_company_body.dart'
    as body_detail_company;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/entities/detail_company_entity.dart'
    as entity_detail_company;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/usecases/detail_company_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:morpheme_http/morpheme_http.dart';

class MockRepository extends Mock implements VerifyAttendanceRepository {}

Future<void> main() async {
  late DetailCompanyUseCase usecase;
  late MockRepository mockRepository;

  setUp(() {
    mockRepository = MockRepository();
    usecase = DetailCompanyUseCase(repository: mockRepository);
  });

  const bodyDetailCompany = body_detail_company.DetailCompanyBody(id: 'id');

  test('Should fetch entity for the body from the repository', () async {
    // arrange
    when(() => mockRepository.detailCompany(bodyDetailCompany)).thenAnswer(
      (_) async => Right(entity_detail_company.DetailCompanyEntity()),
    );
    // act
    final result = await usecase(bodyDetailCompany);
    // assert
    expect(
      result,
      isA<Right<MorphemeFailure, entity_detail_company.DetailCompanyEntity>>(),
    );
    verify(() => mockRepository.detailCompany(bodyDetailCompany));
    verifyNoMoreInteractions(mockRepository);
  });
}
