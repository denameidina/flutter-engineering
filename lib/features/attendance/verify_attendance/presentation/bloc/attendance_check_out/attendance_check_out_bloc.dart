import 'package:async/async.dart';
import 'package:equatable/equatable.dart';
import 'package:morpheme_base/morpheme_base.dart';
import 'package:morpheme_http/morpheme_http.dart';
import 'package:flutter/material.dart';

import '../../../data/models/body/attendance_check_out_body.dart';
import '../../../domain/entities/attendance_check_out_entity.dart';
import '../../../domain/usecases/attendance_check_out_use_case.dart';

part 'attendance_check_out_event.dart';
part 'attendance_check_out_state.dart';

class AttendanceCheckOutBloc
    extends MorphemeBloc<AttendanceCheckOutEvent, AttendanceCheckOutState> {
  AttendanceCheckOutBloc({required this.useCase})
    : super(AttendanceCheckOutInitial()) {
    on<FetchAttendanceCheckOut>((event, emit) async {
      emit(AttendanceCheckOutLoading(event.body, event.headers, event.extra));
      _cancelableOperation = CancelableOperation.fromFuture(
        useCase(
          event.body,
          headers: event.headers,
          cacheStrategy: event.cacheStrategy,
        ),
      );
      final result = await _cancelableOperation?.valueOrCancellation();

      if (result == null) {
        emit(AttendanceCheckOutCanceled(event.extra));
        return;
      }
      emit(
        result.fold(
          (failure) => AttendanceCheckOutFailed(
            event.body,
            event.headers,
            failure,
            event.extra,
          ),
          (success) => AttendanceCheckOutSuccess(
            event.body,
            event.headers,
            success,
            event.extra,
          ),
        ),
      );
    });
    on<CancelAttendanceCheckOut>((event, emit) async {
      _cancelableOperation?.cancel();
      _cancelableOperation = null;
      emit(AttendanceCheckOutCanceled(event.extra));
    });
  }

  final AttendanceCheckOutUseCase useCase;

  CancelableOperation<Either<MorphemeFailure, AttendanceCheckOutEntity>>?
  _cancelableOperation;

  @override
  Future<void> close() {
    _cancelableOperation?.cancel();
    _cancelableOperation = null;
    return super.close();
  }
}
