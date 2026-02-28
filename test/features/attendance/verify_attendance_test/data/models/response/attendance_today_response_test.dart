// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'dart:io';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/mapper.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/response/attendance_today_response.dart'
    as response_attendance_today;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/entities/attendance_today_entity.dart'
    as entity_attendance_today;
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

String readJsonFile(String filePath) => File(filePath).readAsStringSync();

Future<void> main() async {
  initializeDateFormatting();

  const responseAttendanceToday =
      response_attendance_today.AttendanceTodayResponse(
        data: response_attendance_today.DataAttendanceToday(
          checkInStatus: 'string',
          checkInTime: 'string',
          checkOutStatus: 'string',
          checkOutTime: 'string',
          isCheckIn: true,
          isCheckOut: true,
        ),
        meta: response_attendance_today.MetaAttendanceToday(
          code: 0,
          message: 'string',
          status: 'string',
        ),
      );
  final Map<String, dynamic> map = {
    "data": {
      "check_in_status": "string",
      "check_in_time": "string",
      "check_out_status": "string",
      "check_out_time": "string",
      "is_check_in": true,
      "is_check_out": true,
    },
    "meta": {"code": 0, "message": "string", "status": "string"},
  };

  test('mapper response model to AttendanceTodayEntity entity', () async {
    expect(
      responseAttendanceToday.toEntity(),
      isA<entity_attendance_today.AttendanceTodayEntity>(),
    );
  });

  group('fromJson', () {
    test('should return a valid model when the JSON is real data', () async {
      // arrange
      final json = readJsonFile(
        'test/features/attendance/verify_attendance_test/json/attendance_today_success.json',
      );
      // act
      final result = response_attendance_today.AttendanceTodayResponse.fromJson(
        json,
      );
      // assert
      expect(result, responseAttendanceToday);
    });
  });

  group('fromMap', () {
    test(
      'should return a valid model when the Map is an map of response model',
      () async {
        // act
        final result =
            response_attendance_today.AttendanceTodayResponse.fromMap(map);
        // assert
        expect(result, responseAttendanceToday);
      },
    );
  });

  group('toMap', () {
    test('should return a map containing the proper model', () async {
      // act
      final result = responseAttendanceToday.toMap();
      // assert
      expect(result, map);
    });
  });

  group('toJson', () {
    test('should return a JSON String containing the proper model', () async {
      // act
      final result = responseAttendanceToday.toJson();
      // assert
      expect(result, isA<String>());
    });
  });
}
