// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/body/attendance_check_out_body.dart'
    as body_attendance_check_out;

Future<void> main() async {
  initializeDateFormatting();

  test('Test body convert to map', () {
    const bodyAttendanceCheckOut =
        body_attendance_check_out.AttendanceCheckOutBody(
          latitude: 0.0,
          longitude: 0.0,
          photo: 'string',
        );

    final map = bodyAttendanceCheckOut.toMap();

    expect(map, {"latitude": 0.0, "longitude": 0.0, "photo": "string"});
  });
}
