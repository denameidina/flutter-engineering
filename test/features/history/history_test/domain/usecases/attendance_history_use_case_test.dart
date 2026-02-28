// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:morpheme_flutter_lite/features/history/history/domain/repositories/history_repository.dart';
import 'package:morpheme_flutter_lite/features/history/history/data/models/body/attendance_history_body.dart'
    as body_attendance_history;
import 'package:morpheme_flutter_lite/features/history/history/domain/entities/attendance_history_entity.dart'
    as entity_attendance_history;
import 'package:morpheme_flutter_lite/features/history/history/domain/usecases/attendance_history_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:morpheme_http/morpheme_http.dart';

class MockRepository extends Mock implements HistoryRepository {}

Future<void> main() async {
  late AttendanceHistoryUseCase usecase;
  late MockRepository mockRepository;

  setUp(() {
    mockRepository = MockRepository();
    usecase = AttendanceHistoryUseCase(repository: mockRepository);
  });

  const bodyAttendanceHistory = body_attendance_history.AttendanceHistoryBody(
    month: 0,
    year: 0,
    status: 'string',
  );

  test('Should fetch entity for the body from the repository', () async {
    // arrange
    when(
      () => mockRepository.attendanceHistory(bodyAttendanceHistory),
    ).thenAnswer(
      (_) async => Right(entity_attendance_history.AttendanceHistoryEntity()),
    );
    // act
    final result = await usecase(bodyAttendanceHistory);
    // assert
    expect(
      result,
      isA<
        Right<
          MorphemeFailure,
          entity_attendance_history.AttendanceHistoryEntity
        >
      >(),
    );
    verify(() => mockRepository.attendanceHistory(bodyAttendanceHistory));
    verifyNoMoreInteractions(mockRepository);
  });
}
