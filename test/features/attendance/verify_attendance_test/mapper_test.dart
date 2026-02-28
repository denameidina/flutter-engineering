// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/mapper.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/response/detail_company_response.dart'
    as response_detail_company;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/entities/detail_company_entity.dart'
    as entity_detail_company;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/response/attendance_today_response.dart'
    as response_attendance_today;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/entities/attendance_today_entity.dart'
    as entity_attendance_today;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/response/upload_file_response.dart'
    as response_upload_file;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/entities/upload_file_entity.dart'
    as entity_upload_file;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/response/attendance_check_in_response.dart'
    as response_attendance_check_in;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/entities/attendance_check_in_entity.dart'
    as entity_attendance_check_in;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/response/attendance_check_out_response.dart'
    as response_attendance_check_out;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/entities/attendance_check_out_entity.dart'
    as entity_attendance_check_out;
import 'package:flutter_test/flutter_test.dart';

Future<void> main() async {
  test('mapper response model to entity DetailCompany', () {
    final responseDetailCompany = response_detail_company.DetailCompanyResponse(
      meta: response_detail_company.MetaDetailCompany(
        code: 200,
        status: 'success',
        message: 'Company details retrieved',
      ),
      data: response_detail_company.DataDetailCompany(
        id: 1,
        name: 'Nafanesia Academy',
        latitude: -7.35432497,
        longitude: 108.28736418,
        maxRadius: 50,
        createdAt: DateTime.tryParse('2026-02-13T02:37:25.000'),
        updatedAt: DateTime.tryParse('2026-02-13T02:37:25.000'),
      ),
    );
    final entityDetailCompany = entity_detail_company.DetailCompanyEntity(
      meta: entity_detail_company.MetaDetailCompany(
        code: 200,
        status: 'success',
        message: 'Company details retrieved',
      ),
      data: entity_detail_company.DataDetailCompany(
        id: 1,
        name: 'Nafanesia Academy',
        latitude: -7.35432497,
        longitude: 108.28736418,
        maxRadius: 50,
        createdAt: DateTime.tryParse('2026-02-13T02:37:25.000'),
        updatedAt: DateTime.tryParse('2026-02-13T02:37:25.000'),
      ),
    );

    expect(responseDetailCompany.toEntity(), entityDetailCompany);
  });

  test('mapper entity to response model DetailCompany', () {
    final responseDetailCompany = response_detail_company.DetailCompanyResponse(
      meta: response_detail_company.MetaDetailCompany(
        code: 200,
        status: 'success',
        message: 'Company details retrieved',
      ),
      data: response_detail_company.DataDetailCompany(
        id: 1,
        name: 'Nafanesia Academy',
        latitude: -7.35432497,
        longitude: 108.28736418,
        maxRadius: 50,
        createdAt: DateTime.tryParse('2026-02-13T02:37:25.000'),
        updatedAt: DateTime.tryParse('2026-02-13T02:37:25.000'),
      ),
    );
    final entityDetailCompany = entity_detail_company.DetailCompanyEntity(
      meta: entity_detail_company.MetaDetailCompany(
        code: 200,
        status: 'success',
        message: 'Company details retrieved',
      ),
      data: entity_detail_company.DataDetailCompany(
        id: 1,
        name: 'Nafanesia Academy',
        latitude: -7.35432497,
        longitude: 108.28736418,
        maxRadius: 50,
        createdAt: DateTime.tryParse('2026-02-13T02:37:25.000'),
        updatedAt: DateTime.tryParse('2026-02-13T02:37:25.000'),
      ),
    );

    expect(entityDetailCompany.toResponse(), responseDetailCompany);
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

  test('mapper response model to entity UploadFile', () {
    const responseUploadFile = response_upload_file.UploadFileResponse(
      meta: response_upload_file.MetaUploadFile(
        code: 200,
        status: 'success',
        message: 'File uploaded',
      ),
      data: response_upload_file.DataUploadFile(
        url: 'http://localhost:8080/uploads/attendance_2_1771550079.png',
      ),
    );
    const entityUploadFile = entity_upload_file.UploadFileEntity(
      meta: entity_upload_file.MetaUploadFile(
        code: 200,
        status: 'success',
        message: 'File uploaded',
      ),
      data: entity_upload_file.DataUploadFile(
        url: 'http://localhost:8080/uploads/attendance_2_1771550079.png',
      ),
    );

    expect(responseUploadFile.toEntity(), entityUploadFile);
  });

  test('mapper entity to response model UploadFile', () {
    const responseUploadFile = response_upload_file.UploadFileResponse(
      meta: response_upload_file.MetaUploadFile(
        code: 200,
        status: 'success',
        message: 'File uploaded',
      ),
      data: response_upload_file.DataUploadFile(
        url: 'http://localhost:8080/uploads/attendance_2_1771550079.png',
      ),
    );
    const entityUploadFile = entity_upload_file.UploadFileEntity(
      meta: entity_upload_file.MetaUploadFile(
        code: 200,
        status: 'success',
        message: 'File uploaded',
      ),
      data: entity_upload_file.DataUploadFile(
        url: 'http://localhost:8080/uploads/attendance_2_1771550079.png',
      ),
    );

    expect(entityUploadFile.toResponse(), responseUploadFile);
  });

  test('mapper response model to entity AttendanceCheckIn', () {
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
    const entityAttendanceCheckIn =
        entity_attendance_check_in.AttendanceCheckInEntity(
          data: entity_attendance_check_in.DataAttendanceCheckIn(
            date: 'string',
            id: 0,
            status: 'string',
            time: 'string',
          ),
          meta: entity_attendance_check_in.MetaAttendanceCheckIn(
            code: 0,
            message: 'string',
            status: 'string',
          ),
        );

    expect(responseAttendanceCheckIn.toEntity(), entityAttendanceCheckIn);
  });

  test('mapper entity to response model AttendanceCheckIn', () {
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
    const entityAttendanceCheckIn =
        entity_attendance_check_in.AttendanceCheckInEntity(
          data: entity_attendance_check_in.DataAttendanceCheckIn(
            date: 'string',
            id: 0,
            status: 'string',
            time: 'string',
          ),
          meta: entity_attendance_check_in.MetaAttendanceCheckIn(
            code: 0,
            message: 'string',
            status: 'string',
          ),
        );

    expect(entityAttendanceCheckIn.toResponse(), responseAttendanceCheckIn);
  });

  test('mapper response model to entity AttendanceCheckOut', () {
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
    const entityAttendanceCheckOut =
        entity_attendance_check_out.AttendanceCheckOutEntity(
          data: entity_attendance_check_out.DataAttendanceCheckOut(
            checkOutTime: 'string',
            id: 0,
          ),
          meta: entity_attendance_check_out.MetaAttendanceCheckOut(
            code: 0,
            message: 'string',
            status: 'string',
          ),
        );

    expect(responseAttendanceCheckOut.toEntity(), entityAttendanceCheckOut);
  });

  test('mapper entity to response model AttendanceCheckOut', () {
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
    const entityAttendanceCheckOut =
        entity_attendance_check_out.AttendanceCheckOutEntity(
          data: entity_attendance_check_out.DataAttendanceCheckOut(
            checkOutTime: 'string',
            id: 0,
          ),
          meta: entity_attendance_check_out.MetaAttendanceCheckOut(
            code: 0,
            message: 'string',
            status: 'string',
          ),
        );

    expect(entityAttendanceCheckOut.toResponse(), responseAttendanceCheckOut);
  });
}
