import 'package:async/async.dart';
import 'package:equatable/equatable.dart';
import 'package:morpheme_base/morpheme_base.dart';
import 'package:morpheme_http/morpheme_http.dart';
import 'package:flutter/material.dart';

import '../../../data/models/body/detail_company_body.dart';
import '../../../domain/entities/detail_company_entity.dart';
import '../../../domain/usecases/detail_company_use_case.dart';

part 'detail_company_event.dart';
part 'detail_company_state.dart';

class DetailCompanyBloc
    extends MorphemeBloc<DetailCompanyEvent, DetailCompanyState> {
  DetailCompanyBloc({required this.useCase}) : super(DetailCompanyInitial()) {
    on<FetchDetailCompany>((event, emit) async {
      emit(DetailCompanyLoading(event.body, event.headers, event.extra));
      _cancelableOperation = CancelableOperation.fromFuture(
        useCase(
          event.body,
          headers: event.headers,
          cacheStrategy: event.cacheStrategy,
        ),
      );
      final result = await _cancelableOperation?.valueOrCancellation();

      if (result == null) {
        emit(DetailCompanyCanceled(event.extra));
        return;
      }
      emit(
        result.fold(
          (failure) => DetailCompanyFailed(
            event.body,
            event.headers,
            failure,
            event.extra,
          ),
          (success) => DetailCompanySuccess(
            event.body,
            event.headers,
            success,
            event.extra,
          ),
        ),
      );
    });
    on<CancelDetailCompany>((event, emit) async {
      _cancelableOperation?.cancel();
      _cancelableOperation = null;
      emit(DetailCompanyCanceled(event.extra));
    });
  }

  final DetailCompanyUseCase useCase;

  CancelableOperation<Either<MorphemeFailure, DetailCompanyEntity>>?
  _cancelableOperation;

  @override
  Future<void> close() {
    _cancelableOperation?.cancel();
    _cancelableOperation = null;
    return super.close();
  }
}
