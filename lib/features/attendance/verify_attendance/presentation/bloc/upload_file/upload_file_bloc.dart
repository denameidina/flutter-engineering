import 'package:async/async.dart';
import 'package:equatable/equatable.dart';
import 'package:morpheme_base/morpheme_base.dart';
import 'package:morpheme_http/morpheme_http.dart';
import 'package:flutter/material.dart';

import '../../../data/models/body/upload_file_body.dart';
import '../../../domain/entities/upload_file_entity.dart';
import '../../../domain/usecases/upload_file_use_case.dart';

part 'upload_file_event.dart';
part 'upload_file_state.dart';

class UploadFileBloc extends MorphemeBloc<UploadFileEvent, UploadFileState> {
  UploadFileBloc({required this.useCase}) : super(UploadFileInitial()) {
    on<FetchUploadFile>((event, emit) async {
      emit(UploadFileLoading(event.body, event.headers, event.extra));
      _cancelableOperation = CancelableOperation.fromFuture(
        useCase(event.body, headers: event.headers),
      );
      final result = await _cancelableOperation?.valueOrCancellation();

      if (result == null) {
        emit(UploadFileCanceled(event.extra));
        return;
      }
      emit(
        result.fold(
          (failure) =>
              UploadFileFailed(event.body, event.headers, failure, event.extra),
          (success) => UploadFileSuccess(
            event.body,
            event.headers,
            success,
            event.extra,
          ),
        ),
      );
    });
    on<CancelUploadFile>((event, emit) async {
      _cancelableOperation?.cancel();
      _cancelableOperation = null;
      emit(UploadFileCanceled(event.extra));
    });
  }

  final UploadFileUseCase useCase;

  CancelableOperation<Either<MorphemeFailure, UploadFileEntity>>?
  _cancelableOperation;

  @override
  Future<void> close() {
    _cancelableOperation?.cancel();
    _cancelableOperation = null;
    return super.close();
  }
}
