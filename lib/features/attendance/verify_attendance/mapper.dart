import 'data/models/response/detail_company_response.dart'
    as detail_company_response;
import 'domain/entities/detail_company_entity.dart' as detail_company_entity;
import 'data/models/response/attendance_today_response.dart'
    as attendance_today_response;
import 'domain/entities/attendance_today_entity.dart'
    as attendance_today_entity;
import 'data/models/response/upload_file_response.dart' as upload_file_response;
import 'domain/entities/upload_file_entity.dart' as upload_file_entity;
import 'data/models/response/attendance_check_in_response.dart'
    as attendance_check_in_response;
import 'domain/entities/attendance_check_in_entity.dart'
    as attendance_check_in_entity;
import 'data/models/response/attendance_check_out_response.dart'
    as attendance_check_out_response;
import 'domain/entities/attendance_check_out_entity.dart'
    as attendance_check_out_entity;

extension DetailCompanyResponseMapper
    on detail_company_response.DetailCompanyResponse {
  detail_company_entity.DetailCompanyEntity toEntity() =>
      detail_company_entity.DetailCompanyEntity(
        meta: meta?.toEntity(),
        data: data?.toEntity(),
      );
}

extension DetailCompanyEntityMapper
    on detail_company_entity.DetailCompanyEntity {
  detail_company_response.DetailCompanyResponse toResponse() =>
      detail_company_response.DetailCompanyResponse(
        meta: meta?.toResponse(),
        data: data?.toResponse(),
      );
}

extension MetaDetailCompanyResponseMapper
    on detail_company_response.MetaDetailCompany {
  detail_company_entity.MetaDetailCompany toEntity() =>
      detail_company_entity.MetaDetailCompany(
        code: code,
        status: status,
        message: message,
      );
}

extension MetaDetailCompanyEntityMapper
    on detail_company_entity.MetaDetailCompany {
  detail_company_response.MetaDetailCompany toResponse() =>
      detail_company_response.MetaDetailCompany(
        code: code,
        status: status,
        message: message,
      );
}

extension DataDetailCompanyResponseMapper
    on detail_company_response.DataDetailCompany {
  detail_company_entity.DataDetailCompany toEntity() =>
      detail_company_entity.DataDetailCompany(
        id: id,
        name: name,
        latitude: latitude,
        longitude: longitude,
        maxRadius: maxRadius,
        createdAt: createdAt,
        updatedAt: updatedAt,
      );
}

extension DataDetailCompanyEntityMapper
    on detail_company_entity.DataDetailCompany {
  detail_company_response.DataDetailCompany toResponse() =>
      detail_company_response.DataDetailCompany(
        id: id,
        name: name,
        latitude: latitude,
        longitude: longitude,
        maxRadius: maxRadius,
        createdAt: createdAt,
        updatedAt: updatedAt,
      );
}

extension AttendanceTodayResponseMapper
    on attendance_today_response.AttendanceTodayResponse {
  attendance_today_entity.AttendanceTodayEntity toEntity() =>
      attendance_today_entity.AttendanceTodayEntity(
        data: data?.toEntity(),
        meta: meta?.toEntity(),
      );
}

extension AttendanceTodayEntityMapper
    on attendance_today_entity.AttendanceTodayEntity {
  attendance_today_response.AttendanceTodayResponse toResponse() =>
      attendance_today_response.AttendanceTodayResponse(
        data: data?.toResponse(),
        meta: meta?.toResponse(),
      );
}

extension DataAttendanceTodayResponseMapper
    on attendance_today_response.DataAttendanceToday {
  attendance_today_entity.DataAttendanceToday toEntity() =>
      attendance_today_entity.DataAttendanceToday(
        checkInStatus: checkInStatus,
        checkInTime: checkInTime,
        checkOutStatus: checkOutStatus,
        checkOutTime: checkOutTime,
        isCheckIn: isCheckIn,
        isCheckOut: isCheckOut,
      );
}

extension DataAttendanceTodayEntityMapper
    on attendance_today_entity.DataAttendanceToday {
  attendance_today_response.DataAttendanceToday toResponse() =>
      attendance_today_response.DataAttendanceToday(
        checkInStatus: checkInStatus,
        checkInTime: checkInTime,
        checkOutStatus: checkOutStatus,
        checkOutTime: checkOutTime,
        isCheckIn: isCheckIn,
        isCheckOut: isCheckOut,
      );
}

extension MetaAttendanceTodayResponseMapper
    on attendance_today_response.MetaAttendanceToday {
  attendance_today_entity.MetaAttendanceToday toEntity() =>
      attendance_today_entity.MetaAttendanceToday(
        code: code,
        message: message,
        status: status,
      );
}

extension MetaAttendanceTodayEntityMapper
    on attendance_today_entity.MetaAttendanceToday {
  attendance_today_response.MetaAttendanceToday toResponse() =>
      attendance_today_response.MetaAttendanceToday(
        code: code,
        message: message,
        status: status,
      );
}

extension UploadFileResponseMapper on upload_file_response.UploadFileResponse {
  upload_file_entity.UploadFileEntity toEntity() =>
      upload_file_entity.UploadFileEntity(
        meta: meta?.toEntity(),
        data: data?.toEntity(),
      );
}

extension UploadFileEntityMapper on upload_file_entity.UploadFileEntity {
  upload_file_response.UploadFileResponse toResponse() =>
      upload_file_response.UploadFileResponse(
        meta: meta?.toResponse(),
        data: data?.toResponse(),
      );
}

extension MetaUploadFileResponseMapper on upload_file_response.MetaUploadFile {
  upload_file_entity.MetaUploadFile toEntity() =>
      upload_file_entity.MetaUploadFile(
        code: code,
        status: status,
        message: message,
      );
}

extension MetaUploadFileEntityMapper on upload_file_entity.MetaUploadFile {
  upload_file_response.MetaUploadFile toResponse() =>
      upload_file_response.MetaUploadFile(
        code: code,
        status: status,
        message: message,
      );
}

extension DataUploadFileResponseMapper on upload_file_response.DataUploadFile {
  upload_file_entity.DataUploadFile toEntity() =>
      upload_file_entity.DataUploadFile(url: url);
}

extension DataUploadFileEntityMapper on upload_file_entity.DataUploadFile {
  upload_file_response.DataUploadFile toResponse() =>
      upload_file_response.DataUploadFile(url: url);
}

extension AttendanceCheckInResponseMapper
    on attendance_check_in_response.AttendanceCheckInResponse {
  attendance_check_in_entity.AttendanceCheckInEntity toEntity() =>
      attendance_check_in_entity.AttendanceCheckInEntity(
        data: data?.toEntity(),
        meta: meta?.toEntity(),
      );
}

extension AttendanceCheckInEntityMapper
    on attendance_check_in_entity.AttendanceCheckInEntity {
  attendance_check_in_response.AttendanceCheckInResponse toResponse() =>
      attendance_check_in_response.AttendanceCheckInResponse(
        data: data?.toResponse(),
        meta: meta?.toResponse(),
      );
}

extension DataAttendanceCheckInResponseMapper
    on attendance_check_in_response.DataAttendanceCheckIn {
  attendance_check_in_entity.DataAttendanceCheckIn toEntity() =>
      attendance_check_in_entity.DataAttendanceCheckIn(
        date: date,
        id: id,
        status: status,
        time: time,
      );
}

extension DataAttendanceCheckInEntityMapper
    on attendance_check_in_entity.DataAttendanceCheckIn {
  attendance_check_in_response.DataAttendanceCheckIn toResponse() =>
      attendance_check_in_response.DataAttendanceCheckIn(
        date: date,
        id: id,
        status: status,
        time: time,
      );
}

extension MetaAttendanceCheckInResponseMapper
    on attendance_check_in_response.MetaAttendanceCheckIn {
  attendance_check_in_entity.MetaAttendanceCheckIn toEntity() =>
      attendance_check_in_entity.MetaAttendanceCheckIn(
        code: code,
        message: message,
        status: status,
      );
}

extension MetaAttendanceCheckInEntityMapper
    on attendance_check_in_entity.MetaAttendanceCheckIn {
  attendance_check_in_response.MetaAttendanceCheckIn toResponse() =>
      attendance_check_in_response.MetaAttendanceCheckIn(
        code: code,
        message: message,
        status: status,
      );
}

extension AttendanceCheckOutResponseMapper
    on attendance_check_out_response.AttendanceCheckOutResponse {
  attendance_check_out_entity.AttendanceCheckOutEntity toEntity() =>
      attendance_check_out_entity.AttendanceCheckOutEntity(
        data: data?.toEntity(),
        meta: meta?.toEntity(),
      );
}

extension AttendanceCheckOutEntityMapper
    on attendance_check_out_entity.AttendanceCheckOutEntity {
  attendance_check_out_response.AttendanceCheckOutResponse toResponse() =>
      attendance_check_out_response.AttendanceCheckOutResponse(
        data: data?.toResponse(),
        meta: meta?.toResponse(),
      );
}

extension DataAttendanceCheckOutResponseMapper
    on attendance_check_out_response.DataAttendanceCheckOut {
  attendance_check_out_entity.DataAttendanceCheckOut toEntity() =>
      attendance_check_out_entity.DataAttendanceCheckOut(
        checkOutTime: checkOutTime,
        id: id,
      );
}

extension DataAttendanceCheckOutEntityMapper
    on attendance_check_out_entity.DataAttendanceCheckOut {
  attendance_check_out_response.DataAttendanceCheckOut toResponse() =>
      attendance_check_out_response.DataAttendanceCheckOut(
        checkOutTime: checkOutTime,
        id: id,
      );
}

extension MetaAttendanceCheckOutResponseMapper
    on attendance_check_out_response.MetaAttendanceCheckOut {
  attendance_check_out_entity.MetaAttendanceCheckOut toEntity() =>
      attendance_check_out_entity.MetaAttendanceCheckOut(
        code: code,
        message: message,
        status: status,
      );
}

extension MetaAttendanceCheckOutEntityMapper
    on attendance_check_out_entity.MetaAttendanceCheckOut {
  attendance_check_out_response.MetaAttendanceCheckOut toResponse() =>
      attendance_check_out_response.MetaAttendanceCheckOut(
        code: code,
        message: message,
        status: status,
      );
}
