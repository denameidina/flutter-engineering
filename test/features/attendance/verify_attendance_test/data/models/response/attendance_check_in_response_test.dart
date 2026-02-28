// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'dart:io';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/mapper.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/response/attendance_check_in_response.dart'
    as response_attendance_check_in;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/entities/attendance_check_in_entity.dart'
    as entity_attendance_check_in;
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

String readJsonFile(String filePath) => File(filePath).readAsStringSync();

Future<void> main() async {
  initializeDateFormatting();

  const responseAttendanceCheckIn =
      response_attendance_check_in.AttendanceCheckInResponse(
        data: response_attendance_check_in.DataAttendanceCheckIn(
          date: 'string',
          id: 0,
          status: 'string',
          time: 'string',
        ),
        meta: response_attendance_check_in.MetaAttendanceCheckIn(
          code: 0,
          message: 'string',
          status: 'string',
        ),
      );
  final Map<String, dynamic> map = {
    "data": {"date": "string", "id": 0, "status": "string", "time": "string"},
    "meta": {"code": 0, "message": "string", "status": "string"},
  };

  test('mapper response model to AttendanceCheckInEntity entity', () async {
    expect(
      responseAttendanceCheckIn.toEntity(),
      isA<entity_attendance_check_in.AttendanceCheckInEntity>(),
    );
  });

  group('fromJson', () {
    test('should return a valid model when the JSON is real data', () async {
      // arrange
      final json = readJsonFile(
        'test/features/attendance/verify_attendance_test/json/attendance_check_in_success.json',
      );
      // act
      final result =
          response_attendance_check_in.AttendanceCheckInResponse.fromJson(json);
      // assert
      expect(result, responseAttendanceCheckIn);
    });
  });

  group('fromMap', () {
    test(
      'should return a valid model when the Map is an map of response model',
      () async {
        // act
        final result =
            response_attendance_check_in.AttendanceCheckInResponse.fromMap(map);
        // assert
        expect(result, responseAttendanceCheckIn);
      },
    );
  });

  group('toMap', () {
    test('should return a map containing the proper model', () async {
      // act
      final result = responseAttendanceCheckIn.toMap();
      // assert
      expect(result, map);
    });
  });

  group('toJson', () {
    test('should return a JSON String containing the proper model', () async {
      // act
      final result = responseAttendanceCheckIn.toJson();
      // assert
      expect(result, isA<String>());
    });
  });
}
