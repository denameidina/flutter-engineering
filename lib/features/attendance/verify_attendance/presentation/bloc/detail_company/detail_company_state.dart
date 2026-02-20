part of 'detail_company_bloc.dart';

@immutable
abstract class DetailCompanyState extends Equatable {
  bool get isInitial => this is DetailCompanyInitial;
  bool get isLoading => this is DetailCompanyLoading;
  bool get isFailed => this is DetailCompanyFailed;
  bool get isSuccess => this is DetailCompanySuccess;
  bool get isCanceled => this is DetailCompanyCanceled;

  bool get isNotInitial => this is! DetailCompanyInitial;
  bool get isNotLoading => this is! DetailCompanyLoading;
  bool get isNotFailed => this is! DetailCompanyFailed;
  bool get isNotSuccess => this is! DetailCompanySuccess;
  bool get isNotCanceled => this is! DetailCompanyCanceled;

  void when({
    void Function(DetailCompanyInitial state)? onInitial,
    void Function(DetailCompanyLoading state)? onLoading,
    void Function(DetailCompanyFailed state)? onFailed,
    void Function(DetailCompanySuccess state)? onSuccess,
    void Function(DetailCompanyCanceled state)? onCanceled,
  }) {
    final state = this;
    if (state is DetailCompanyInitial) {
      onInitial?.call(state);
    } else if (state is DetailCompanyLoading) {
      onLoading?.call(state);
    } else if (state is DetailCompanyFailed) {
      onFailed?.call(state);
    } else if (state is DetailCompanySuccess) {
      onSuccess?.call(state);
    } else if (state is DetailCompanyCanceled) {
      onCanceled?.call(state);
    }
  }

  Widget builder({
    Widget Function(DetailCompanyInitial state)? onInitial,
    Widget Function(DetailCompanyLoading state)? onLoading,
    Widget Function(DetailCompanyFailed state)? onFailed,
    Widget Function(DetailCompanySuccess state)? onSuccess,
    Widget Function(DetailCompanyCanceled state)? onCanceled,

    Widget Function(DetailCompanyState state)? onStateBuilder,
  }) {
    final state = this;
    final defaultWidget = onStateBuilder?.call(this) ?? const SizedBox.shrink();

    if (state is DetailCompanyInitial) {
      return onInitial?.call(state) ?? defaultWidget;
    } else if (state is DetailCompanyLoading) {
      return onLoading?.call(state) ?? defaultWidget;
    } else if (state is DetailCompanyFailed) {
      return onFailed?.call(state) ?? defaultWidget;
    } else if (state is DetailCompanySuccess) {
      return onSuccess?.call(state) ?? defaultWidget;
    } else if (state is DetailCompanyCanceled) {
      return onCanceled?.call(state) ?? defaultWidget;
    } else {
      return defaultWidget;
    }
  }
}

class DetailCompanyInitial extends DetailCompanyState {
  @override
  List<Object?> get props => [];
}

class DetailCompanyLoading extends DetailCompanyState {
  DetailCompanyLoading(this.body, this.headers, this.extra);

  final DetailCompanyBody body;
  final Map<String, String>? headers;
  final dynamic extra;

  @override
  List<Object?> get props => [body, headers, extra];
}

class DetailCompanyFailed extends DetailCompanyState {
  DetailCompanyFailed(this.body, this.headers, this.failure, this.extra);

  final DetailCompanyBody body;
  final Map<String, String>? headers;
  final MorphemeFailure failure;
  final dynamic extra;

  @override
  List<Object?> get props => [body, headers, failure, extra];
}

class DetailCompanyCanceled extends DetailCompanyState {
  DetailCompanyCanceled(this.extra);

  final dynamic extra;

  @override
  List<Object?> get props => [extra];
}

class DetailCompanySuccess extends DetailCompanyState {
  DetailCompanySuccess(this.body, this.headers, this.data, this.extra);

  final DetailCompanyBody body;
  final Map<String, String>? headers;
  final DetailCompanyEntity data;
  final dynamic extra;

  @override
  List<Object?> get props => [body, headers, data, extra];
}
