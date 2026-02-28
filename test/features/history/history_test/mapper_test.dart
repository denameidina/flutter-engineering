// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:morpheme_flutter_lite/features/history/history/mapper.dart';
import 'package:morpheme_flutter_lite/features/history/history/data/models/response/attendance_history_response.dart'
    as response_attendance_history;
import 'package:morpheme_flutter_lite/features/history/history/domain/entities/attendance_history_entity.dart'
    as entity_attendance_history;
import 'package:flutter_test/flutter_test.dart';

Future<void> main() async {
  test('mapper response model to entity AttendanceHistory', () {
    final responseAttendanceHistory =
        response_attendance_history.AttendanceHistoryResponse(
          data: [
            response_attendance_history.DataAttendanceHistory(
              checkInTime: 'string',
              checkOutTime: 'string',
              date: DateTime.tryParse('2026-02-13'),
              status: 'string',
            ),
          ],
          meta: response_attendance_history.MetaAttendanceHistory(
            code: 0,
            message: 'string',
            status: 'string',
          ),
        );
    final entityAttendanceHistory =
        entity_attendance_history.AttendanceHistoryEntity(
          data: [
            entity_attendance_history.DataAttendanceHistory(
              checkInTime: 'string',
              checkOutTime: 'string',
              date: DateTime.tryParse('2026-02-13'),
              status: 'string',
            ),
          ],
          meta: entity_attendance_history.MetaAttendanceHistory(
            code: 0,
            message: 'string',
            status: 'string',
          ),
        );

    expect(responseAttendanceHistory.toEntity(), entityAttendanceHistory);
  });

  test('mapper entity to response model AttendanceHistory', () {
    final responseAttendanceHistory =
        response_attendance_history.AttendanceHistoryResponse(
          data: [
            response_attendance_history.DataAttendanceHistory(
              checkInTime: 'string',
              checkOutTime: 'string',
              date: DateTime.tryParse('2026-02-13'),
              status: 'string',
            ),
          ],
          meta: response_attendance_history.MetaAttendanceHistory(
            code: 0,
            message: 'string',
            status: 'string',
          ),
        );
    final entityAttendanceHistory =
        entity_attendance_history.AttendanceHistoryEntity(
          data: [
            entity_attendance_history.DataAttendanceHistory(
              checkInTime: 'string',
              checkOutTime: 'string',
              date: DateTime.tryParse('2026-02-13'),
              status: 'string',
            ),
          ],
          meta: entity_attendance_history.MetaAttendanceHistory(
            code: 0,
            message: 'string',
            status: 'string',
          ),
        );

    expect(entityAttendanceHistory.toResponse(), responseAttendanceHistory);
  });
}
