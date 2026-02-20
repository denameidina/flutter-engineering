import 'package:async/async.dart';
import 'package:equatable/equatable.dart';
import 'package:morpheme_base/morpheme_base.dart';
import 'package:morpheme_http/morpheme_http.dart';
import 'package:flutter/material.dart';

import '../../../data/models/body/attendance_check_in_body.dart';
import '../../../domain/entities/attendance_check_in_entity.dart';
import '../../../domain/usecases/attendance_check_in_use_case.dart';

part 'attendance_check_in_event.dart';
part 'attendance_check_in_state.dart';

class AttendanceCheckInBloc
    extends MorphemeBloc<AttendanceCheckInEvent, AttendanceCheckInState> {
  AttendanceCheckInBloc({required this.useCase})
    : super(AttendanceCheckInInitial()) {
    on<FetchAttendanceCheckIn>((event, emit) async {
      emit(AttendanceCheckInLoading(event.body, event.headers, event.extra));
      _cancelableOperation = CancelableOperation.fromFuture(
        useCase(
          event.body,
          headers: event.headers,
          cacheStrategy: event.cacheStrategy,
        ),
      );
      final result = await _cancelableOperation?.valueOrCancellation();

      if (result == null) {
        emit(AttendanceCheckInCanceled(event.extra));
        return;
      }
      emit(
        result.fold(
          (failure) => AttendanceCheckInFailed(
            event.body,
            event.headers,
            failure,
            event.extra,
          ),
          (success) => AttendanceCheckInSuccess(
            event.body,
            event.headers,
            success,
            event.extra,
          ),
        ),
      );
    });
    on<CancelAttendanceCheckIn>((event, emit) async {
      _cancelableOperation?.cancel();
      _cancelableOperation = null;
      emit(AttendanceCheckInCanceled(event.extra));
    });
  }

  final AttendanceCheckInUseCase useCase;

  CancelableOperation<Either<MorphemeFailure, AttendanceCheckInEntity>>?
  _cancelableOperation;

  @override
  Future<void> close() {
    _cancelableOperation?.cancel();
    _cancelableOperation = null;
    return super.close();
  }
}
