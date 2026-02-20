part of 'attendance_check_out_bloc.dart';

@immutable
abstract class AttendanceCheckOutState extends Equatable {
  bool get isInitial => this is AttendanceCheckOutInitial;
  bool get isLoading => this is AttendanceCheckOutLoading;
  bool get isFailed => this is AttendanceCheckOutFailed;
  bool get isSuccess => this is AttendanceCheckOutSuccess;
  bool get isCanceled => this is AttendanceCheckOutCanceled;

  bool get isNotInitial => this is! AttendanceCheckOutInitial;
  bool get isNotLoading => this is! AttendanceCheckOutLoading;
  bool get isNotFailed => this is! AttendanceCheckOutFailed;
  bool get isNotSuccess => this is! AttendanceCheckOutSuccess;
  bool get isNotCanceled => this is! AttendanceCheckOutCanceled;

  void when({
    void Function(AttendanceCheckOutInitial state)? onInitial,
    void Function(AttendanceCheckOutLoading state)? onLoading,
    void Function(AttendanceCheckOutFailed state)? onFailed,
    void Function(AttendanceCheckOutSuccess state)? onSuccess,
    void Function(AttendanceCheckOutCanceled state)? onCanceled,
  }) {
    final state = this;
    if (state is AttendanceCheckOutInitial) {
      onInitial?.call(state);
    } else if (state is AttendanceCheckOutLoading) {
      onLoading?.call(state);
    } else if (state is AttendanceCheckOutFailed) {
      onFailed?.call(state);
    } else if (state is AttendanceCheckOutSuccess) {
      onSuccess?.call(state);
    } else if (state is AttendanceCheckOutCanceled) {
      onCanceled?.call(state);
    }
  }

  Widget builder({
    Widget Function(AttendanceCheckOutInitial state)? onInitial,
    Widget Function(AttendanceCheckOutLoading state)? onLoading,
    Widget Function(AttendanceCheckOutFailed state)? onFailed,
    Widget Function(AttendanceCheckOutSuccess state)? onSuccess,
    Widget Function(AttendanceCheckOutCanceled state)? onCanceled,

    Widget Function(AttendanceCheckOutState state)? onStateBuilder,
  }) {
    final state = this;
    final defaultWidget = onStateBuilder?.call(this) ?? const SizedBox.shrink();

    if (state is AttendanceCheckOutInitial) {
      return onInitial?.call(state) ?? defaultWidget;
    } else if (state is AttendanceCheckOutLoading) {
      return onLoading?.call(state) ?? defaultWidget;
    } else if (state is AttendanceCheckOutFailed) {
      return onFailed?.call(state) ?? defaultWidget;
    } else if (state is AttendanceCheckOutSuccess) {
      return onSuccess?.call(state) ?? defaultWidget;
    } else if (state is AttendanceCheckOutCanceled) {
      return onCanceled?.call(state) ?? defaultWidget;
    } else {
      return defaultWidget;
    }
  }
}

class AttendanceCheckOutInitial extends AttendanceCheckOutState {
  @override
  List<Object?> get props => [];
}

class AttendanceCheckOutLoading extends AttendanceCheckOutState {
  AttendanceCheckOutLoading(this.body, this.headers, this.extra);

  final AttendanceCheckOutBody body;
  final Map<String, String>? headers;
  final dynamic extra;

  @override
  List<Object?> get props => [body, headers, extra];
}

class AttendanceCheckOutFailed extends AttendanceCheckOutState {
  AttendanceCheckOutFailed(this.body, this.headers, this.failure, this.extra);

  final AttendanceCheckOutBody body;
  final Map<String, String>? headers;
  final MorphemeFailure failure;
  final dynamic extra;

  @override
  List<Object?> get props => [body, headers, failure, extra];
}

class AttendanceCheckOutCanceled extends AttendanceCheckOutState {
  AttendanceCheckOutCanceled(this.extra);

  final dynamic extra;

  @override
  List<Object?> get props => [extra];
}

class AttendanceCheckOutSuccess extends AttendanceCheckOutState {
  AttendanceCheckOutSuccess(this.body, this.headers, this.data, this.extra);

  final AttendanceCheckOutBody body;
  final Map<String, String>? headers;
  final AttendanceCheckOutEntity data;
  final dynamic extra;

  @override
  List<Object?> get props => [body, headers, data, extra];
}
