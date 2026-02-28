// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'dart:io';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/mapper.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/response/attendance_check_out_response.dart'
    as response_attendance_check_out;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/entities/attendance_check_out_entity.dart'
    as entity_attendance_check_out;
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

String readJsonFile(String filePath) => File(filePath).readAsStringSync();

Future<void> main() async {
  initializeDateFormatting();

  const responseAttendanceCheckOut =
      response_attendance_check_out.AttendanceCheckOutResponse(
        data: response_attendance_check_out.DataAttendanceCheckOut(
          checkOutTime: 'string',
          id: 0,
        ),
        meta: response_attendance_check_out.MetaAttendanceCheckOut(
          code: 0,
          message: 'string',
          status: 'string',
        ),
      );
  final Map<String, dynamic> map = {
    "data": {"check_out_time": "string", "id": 0},
    "meta": {"code": 0, "message": "string", "status": "string"},
  };

  test('mapper response model to AttendanceCheckOutEntity entity', () async {
    expect(
      responseAttendanceCheckOut.toEntity(),
      isA<entity_attendance_check_out.AttendanceCheckOutEntity>(),
    );
  });

  group('fromJson', () {
    test('should return a valid model when the JSON is real data', () async {
      // arrange
      final json = readJsonFile(
        'test/features/attendance/verify_attendance_test/json/attendance_check_out_success.json',
      );
      // act
      final result = response_attendance_check_out
          .AttendanceCheckOutResponse.fromJson(json);
      // assert
      expect(result, responseAttendanceCheckOut);
    });
  });

  group('fromMap', () {
    test(
      'should return a valid model when the Map is an map of response model',
      () async {
        // act
        final result = response_attendance_check_out
            .AttendanceCheckOutResponse.fromMap(map);
        // assert
        expect(result, responseAttendanceCheckOut);
      },
    );
  });

  group('toMap', () {
    test('should return a map containing the proper model', () async {
      // act
      final result = responseAttendanceCheckOut.toMap();
      // assert
      expect(result, map);
    });
  });

  group('toJson', () {
    test('should return a JSON String containing the proper model', () async {
      // act
      final result = responseAttendanceCheckOut.toJson();
      // assert
      expect(result, isA<String>());
    });
  });
}
