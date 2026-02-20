import 'package:async/async.dart';
import 'package:equatable/equatable.dart';
import 'package:morpheme_base/morpheme_base.dart';
import 'package:morpheme_http/morpheme_http.dart';
import 'package:flutter/material.dart';

import '../../../data/models/body/profile_body.dart';
import '../../../domain/entities/profile_entity.dart';
import '../../../domain/usecases/profile_use_case.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends MorphemeBloc<ProfileEvent, ProfileState> {
  ProfileBloc({required this.useCase}) : super(ProfileInitial()) {
    on<FetchProfile>((event, emit) async {
      emit(ProfileLoading(event.body, event.headers, event.extra));
      _cancelableOperation = CancelableOperation.fromFuture(
        useCase(
          event.body,
          headers: event.headers,
          cacheStrategy: event.cacheStrategy,
        ),
      );
      final result = await _cancelableOperation?.valueOrCancellation();

      if (result == null) {
        emit(ProfileCanceled(event.extra));
        return;
      }
      emit(
        result.fold(
          (failure) =>
              ProfileFailed(event.body, event.headers, failure, event.extra),
          (success) =>
              ProfileSuccess(event.body, event.headers, success, event.extra),
        ),
      );
    });
    on<CancelProfile>((event, emit) async {
      _cancelableOperation?.cancel();
      _cancelableOperation = null;
      emit(ProfileCanceled(event.extra));
    });
  }

  final ProfileUseCase useCase;

  CancelableOperation<Either<MorphemeFailure, ProfileEntity>>?
  _cancelableOperation;

  @override
  Future<void> close() {
    _cancelableOperation?.cancel();
    _cancelableOperation = null;
    return super.close();
  }
}
