import 'package:async/async.dart';
import 'package:equatable/equatable.dart';
import 'package:morpheme_base/morpheme_base.dart';
import 'package:morpheme_http/morpheme_http.dart';
import 'package:flutter/material.dart';

import '../../../data/models/body/attendance_history_body.dart';
import '../../../domain/entities/attendance_history_entity.dart';
import '../../../domain/usecases/attendance_history_use_case.dart';

part 'attendance_history_event.dart';
part 'attendance_history_state.dart';

class AttendanceHistoryBloc
    extends MorphemeBloc<AttendanceHistoryEvent, AttendanceHistoryState> {
  AttendanceHistoryBloc({required this.useCase})
    : super(AttendanceHistoryInitial()) {
    on<FetchAttendanceHistory>((event, emit) async {
      emit(AttendanceHistoryLoading(event.body, event.headers, event.extra));
      _cancelableOperation = CancelableOperation.fromFuture(
        useCase(
          event.body,
          headers: event.headers,
          cacheStrategy: event.cacheStrategy,
        ),
      );
      final result = await _cancelableOperation?.valueOrCancellation();

      if (result == null) {
        emit(AttendanceHistoryCanceled(event.extra));
        return;
      }
      emit(
        result.fold(
          (failure) => AttendanceHistoryFailed(
            event.body,
            event.headers,
            failure,
            event.extra,
          ),
          (success) => AttendanceHistorySuccess(
            event.body,
            event.headers,
            success,
            event.extra,
          ),
        ),
      );
    });
    on<CancelAttendanceHistory>((event, emit) async {
      _cancelableOperation?.cancel();
      _cancelableOperation = null;
      emit(AttendanceHistoryCanceled(event.extra));
    });
  }

  final AttendanceHistoryUseCase useCase;

  CancelableOperation<Either<MorphemeFailure, AttendanceHistoryEntity>>?
  _cancelableOperation;

  @override
  Future<void> close() {
    _cancelableOperation?.cancel();
    _cancelableOperation = null;
    return super.close();
  }
}
