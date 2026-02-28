// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:morpheme_flutter_lite/features/home/home/mapper.dart';
import 'package:morpheme_flutter_lite/features/home/home/data/models/response/profile_response.dart'
    as response_profile;
import 'package:morpheme_flutter_lite/features/home/home/domain/entities/profile_entity.dart'
    as entity_profile;
import 'package:morpheme_flutter_lite/features/home/home/data/models/response/attendance_today_response.dart'
    as response_attendance_today;
import 'package:morpheme_flutter_lite/features/home/home/domain/entities/attendance_today_entity.dart'
    as entity_attendance_today;
import 'package:flutter_test/flutter_test.dart';

Future<void> main() async {
  test('mapper response model to entity Profile', () {
    const responseProfile = response_profile.ProfileResponse(
      data: response_profile.DataProfile(
        avatarUrl: 'string',
        companyId: 0,
        createdAt: 'string',
        division: 'string',
        email: 'string',
        fullName: 'string',
        id: 0,
        nip: 'string',
        role: 'string',
        updatedAt: 'string',
      ),
      meta: response_profile.MetaProfile(
        code: 0,
        message: 'string',
        status: 'string',
      ),
    );
    const entityProfile = entity_profile.ProfileEntity(
      data: entity_profile.DataProfile(
        avatarUrl: 'string',
        companyId: 0,
        createdAt: 'string',
        division: 'string',
        email: 'string',
        fullName: 'string',
        id: 0,
        nip: 'string',
        role: 'string',
        updatedAt: 'string',
      ),
      meta: entity_profile.MetaProfile(
        code: 0,
        message: 'string',
        status: 'string',
      ),
    );

    expect(responseProfile.toEntity(), entityProfile);
  });

  test('mapper entity to response model Profile', () {
    const responseProfile = response_profile.ProfileResponse(
      data: response_profile.DataProfile(
        avatarUrl: 'string',
        companyId: 0,
        createdAt: 'string',
        division: 'string',
        email: 'string',
        fullName: 'string',
        id: 0,
        nip: 'string',
        role: 'string',
        updatedAt: 'string',
      ),
      meta: response_profile.MetaProfile(
        code: 0,
        message: 'string',
        status: 'string',
      ),
    );
    const entityProfile = entity_profile.ProfileEntity(
      data: entity_profile.DataProfile(
        avatarUrl: 'string',
        companyId: 0,
        createdAt: 'string',
        division: 'string',
        email: 'string',
        fullName: 'string',
        id: 0,
        nip: 'string',
        role: 'string',
        updatedAt: 'string',
      ),
      meta: entity_profile.MetaProfile(
        code: 0,
        message: 'string',
        status: 'string',
      ),
    );

    expect(entityProfile.toResponse(), responseProfile);
  });

  test('mapper response model to entity AttendanceToday', () {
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
    const entityAttendanceToday = entity_attendance_today.AttendanceTodayEntity(
      data: entity_attendance_today.DataAttendanceToday(
        checkInStatus: 'string',
        checkInTime: 'string',
        checkOutStatus: 'string',
        checkOutTime: 'string',
        isCheckIn: true,
        isCheckOut: true,
      ),
      meta: entity_attendance_today.MetaAttendanceToday(
        code: 0,
        message: 'string',
        status: 'string',
      ),
    );

    expect(responseAttendanceToday.toEntity(), entityAttendanceToday);
  });

  test('mapper entity to response model AttendanceToday', () {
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
    const entityAttendanceToday = entity_attendance_today.AttendanceTodayEntity(
      data: entity_attendance_today.DataAttendanceToday(
        checkInStatus: 'string',
        checkInTime: 'string',
        checkOutStatus: 'string',
        checkOutTime: 'string',
        isCheckIn: true,
        isCheckOut: true,
      ),
      meta: entity_attendance_today.MetaAttendanceToday(
        code: 0,
        message: 'string',
        status: 'string',
      ),
    );

    expect(entityAttendanceToday.toResponse(), responseAttendanceToday);
  });
}
