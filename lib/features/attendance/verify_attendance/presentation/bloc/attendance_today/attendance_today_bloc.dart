import 'package:async/async.dart';
import 'package:equatable/equatable.dart';
import 'package:morpheme_base/morpheme_base.dart';
import 'package:morpheme_http/morpheme_http.dart';
import 'package:flutter/material.dart';

import '../../../data/models/body/attendance_today_body.dart';
import '../../../domain/entities/attendance_today_entity.dart';
import '../../../domain/usecases/attendance_today_use_case.dart';

part 'attendance_today_event.dart';
part 'attendance_today_state.dart';

class AttendanceTodayBloc
    extends MorphemeBloc<AttendanceTodayEvent, AttendanceTodayState> {
  AttendanceTodayBloc({required this.useCase})
    : super(AttendanceTodayInitial()) {
    on<FetchAttendanceToday>((event, emit) async {
      emit(AttendanceTodayLoading(event.body, event.headers, event.extra));
      _cancelableOperation = CancelableOperation.fromFuture(
        useCase(
          event.body,
          headers: event.headers,
          cacheStrategy: event.cacheStrategy,
        ),
      );
      final result = await _cancelableOperation?.valueOrCancellation();

      if (result == null) {
        emit(AttendanceTodayCanceled(event.extra));
        return;
      }
      emit(
        result.fold(
          (failure) => AttendanceTodayFailed(
            event.body,
            event.headers,
            failure,
            event.extra,
          ),
          (success) => AttendanceTodaySuccess(
            event.body,
            event.headers,
            success,
            event.extra,
          ),
        ),
      );
    });
    on<CancelAttendanceToday>((event, emit) async {
      _cancelableOperation?.cancel();
      _cancelableOperation = null;
      emit(AttendanceTodayCanceled(event.extra));
    });
  }

  final AttendanceTodayUseCase useCase;

  CancelableOperation<Either<MorphemeFailure, AttendanceTodayEntity>>?
  _cancelableOperation;

  @override
  Future<void> close() {
    _cancelableOperation?.cancel();
    _cancelableOperation = null;
    return super.close();
  }
}
