import 'data/models/response/attendance_history_response.dart'
    as attendance_history_response;
import 'domain/entities/attendance_history_entity.dart'
    as attendance_history_entity;

extension AttendanceHistoryResponseMapper
    on attendance_history_response.AttendanceHistoryResponse {
  attendance_history_entity.AttendanceHistoryEntity toEntity() =>
      attendance_history_entity.AttendanceHistoryEntity(
        data: data?.map((e) => e.toEntity()).toList(),
        meta: meta?.toEntity(),
      );
}

extension AttendanceHistoryEntityMapper
    on attendance_history_entity.AttendanceHistoryEntity {
  attendance_history_response.AttendanceHistoryResponse toResponse() =>
      attendance_history_response.AttendanceHistoryResponse(
        data: data?.map((e) => e.toResponse()).toList(),
        meta: meta?.toResponse(),
      );
}

extension DataAttendanceHistoryResponseMapper
    on attendance_history_response.DataAttendanceHistory {
  attendance_history_entity.DataAttendanceHistory toEntity() =>
      attendance_history_entity.DataAttendanceHistory(
        checkInTime: checkInTime,
        checkOutTime: checkOutTime,
        date: date,
        status: status,
      );
}

extension DataAttendanceHistoryEntityMapper
    on attendance_history_entity.DataAttendanceHistory {
  attendance_history_response.DataAttendanceHistory toResponse() =>
      attendance_history_response.DataAttendanceHistory(
        checkInTime: checkInTime,
        checkOutTime: checkOutTime,
        date: date,
        status: status,
      );
}

extension MetaAttendanceHistoryResponseMapper
    on attendance_history_response.MetaAttendanceHistory {
  attendance_history_entity.MetaAttendanceHistory toEntity() =>
      attendance_history_entity.MetaAttendanceHistory(
        code: code,
        message: message,
        status: status,
      );
}

extension MetaAttendanceHistoryEntityMapper
    on attendance_history_entity.MetaAttendanceHistory {
  attendance_history_response.MetaAttendanceHistory toResponse() =>
      attendance_history_response.MetaAttendanceHistory(
        code: code,
        message: message,
        status: status,
      );
}
