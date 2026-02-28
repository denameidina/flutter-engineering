// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/repositories/verify_attendance_repository.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/body/upload_file_body.dart'
    as body_upload_file;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/entities/upload_file_entity.dart'
    as entity_upload_file;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/usecases/upload_file_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:morpheme_http/morpheme_http.dart';

class MockRepository extends Mock implements VerifyAttendanceRepository {}

Future<void> main() async {
  late UploadFileUseCase usecase;
  late MockRepository mockRepository;

  setUp(() {
    mockRepository = MockRepository();
    usecase = UploadFileUseCase(repository: mockRepository);
  });

  const bodyUploadFile = body_upload_file.UploadFileBody(
    type: 'attendance/profile',
  );

  test('Should fetch entity for the body from the repository', () async {
    // arrange
    when(
      () => mockRepository.uploadFile(bodyUploadFile),
    ).thenAnswer((_) async => Right(entity_upload_file.UploadFileEntity()));
    // act
    final result = await usecase(bodyUploadFile);
    // assert
    expect(
      result,
      isA<Right<MorphemeFailure, entity_upload_file.UploadFileEntity>>(),
    );
    verify(() => mockRepository.uploadFile(bodyUploadFile));
    verifyNoMoreInteractions(mockRepository);
  });
}
