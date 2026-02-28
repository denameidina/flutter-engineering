// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'dart:io';
import 'package:morpheme_flutter_lite/features/history/history/mapper.dart';
import 'package:morpheme_flutter_lite/features/history/history/data/models/response/attendance_history_response.dart'
    as response_attendance_history;
import 'package:morpheme_flutter_lite/features/history/history/domain/entities/attendance_history_entity.dart'
    as entity_attendance_history;
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

String readJsonFile(String filePath) => File(filePath).readAsStringSync();

Future<void> main() async {
  initializeDateFormatting();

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
  final Map<String, dynamic> map = {
    "data": [
      {
        "check_in_time": "string",
        "check_out_time": "string",
        "date": DateTime.tryParse("2026-02-13 00:00:00")?.toIso8601String(),
        "status": "string",
      },
    ],
    "meta": {"code": 0, "message": "string", "status": "string"},
  };

  test('mapper response model to AttendanceHistoryEntity entity', () async {
    expect(
      responseAttendanceHistory.toEntity(),
      isA<entity_attendance_history.AttendanceHistoryEntity>(),
    );
  });

  group('fromJson', () {
    test('should return a valid model when the JSON is real data', () async {
      // arrange
      final json = readJsonFile(
        'test/features/history/history_test/json/attendance_history_success.json',
      );
      // act
      final result =
          response_attendance_history.AttendanceHistoryResponse.fromJson(json);
      // assert
      expect(result, responseAttendanceHistory);
    });
  });

  group('fromMap', () {
    test(
      'should return a valid model when the Map is an map of response model',
      () async {
        // act
        final result =
            response_attendance_history.AttendanceHistoryResponse.fromMap(map);
        // assert
        expect(result, responseAttendanceHistory);
      },
    );
  });

  group('toMap', () {
    test('should return a map containing the proper model', () async {
      // act
      final result = responseAttendanceHistory.toMap();
      // assert
      expect(result, map);
    });
  });

  group('toJson', () {
    test('should return a JSON String containing the proper model', () async {
      // act
      final result = responseAttendanceHistory.toJson();
      // assert
      expect(result, isA<String>());
    });
  });
}
