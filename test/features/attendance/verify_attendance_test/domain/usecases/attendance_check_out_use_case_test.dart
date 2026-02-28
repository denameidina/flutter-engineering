// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/repositories/verify_attendance_repository.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/body/attendance_check_out_body.dart'
    as body_attendance_check_out;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/entities/attendance_check_out_entity.dart'
    as entity_attendance_check_out;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/usecases/attendance_check_out_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:morpheme_http/morpheme_http.dart';

class MockRepository extends Mock implements VerifyAttendanceRepository {}

Future<void> main() async {
  late AttendanceCheckOutUseCase usecase;
  late MockRepository mockRepository;

  setUp(() {
    mockRepository = MockRepository();
    usecase = AttendanceCheckOutUseCase(repository: mockRepository);
  });

  const bodyAttendanceCheckOut =
      body_attendance_check_out.AttendanceCheckOutBody(
        latitude: 0.0,
        longitude: 0.0,
        photo: 'string',
      );

  test('Should fetch entity for the body from the repository', () async {
    // arrange
    when(
      () => mockRepository.attendanceCheckOut(bodyAttendanceCheckOut),
    ).thenAnswer(
      (_) async =>
          Right(entity_attendance_check_out.AttendanceCheckOutEntity()),
    );
    // act
    final result = await usecase(bodyAttendanceCheckOut);
    // assert
    expect(
      result,
      isA<
        Right<
          MorphemeFailure,
          entity_attendance_check_out.AttendanceCheckOutEntity
        >
      >(),
    );
    verify(() => mockRepository.attendanceCheckOut(bodyAttendanceCheckOut));
    verifyNoMoreInteractions(mockRepository);
  });
}
