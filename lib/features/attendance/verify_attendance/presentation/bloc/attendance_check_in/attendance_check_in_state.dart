part of 'attendance_check_in_bloc.dart';

@immutable
abstract class AttendanceCheckInState extends Equatable {
  bool get isInitial => this is AttendanceCheckInInitial;
  bool get isLoading => this is AttendanceCheckInLoading;
  bool get isFailed => this is AttendanceCheckInFailed;
  bool get isSuccess => this is AttendanceCheckInSuccess;
  bool get isCanceled => this is AttendanceCheckInCanceled;

  bool get isNotInitial => this is! AttendanceCheckInInitial;
  bool get isNotLoading => this is! AttendanceCheckInLoading;
  bool get isNotFailed => this is! AttendanceCheckInFailed;
  bool get isNotSuccess => this is! AttendanceCheckInSuccess;
  bool get isNotCanceled => this is! AttendanceCheckInCanceled;

  void when({
    void Function(AttendanceCheckInInitial state)? onInitial,
    void Function(AttendanceCheckInLoading state)? onLoading,
    void Function(AttendanceCheckInFailed state)? onFailed,
    void Function(AttendanceCheckInSuccess state)? onSuccess,
    void Function(AttendanceCheckInCanceled state)? onCanceled,
  }) {
    final state = this;
    if (state is AttendanceCheckInInitial) {
      onInitial?.call(state);
    } else if (state is AttendanceCheckInLoading) {
      onLoading?.call(state);
    } else if (state is AttendanceCheckInFailed) {
      onFailed?.call(state);
    } else if (state is AttendanceCheckInSuccess) {
      onSuccess?.call(state);
    } else if (state is AttendanceCheckInCanceled) {
      onCanceled?.call(state);
    }
  }

  Widget builder({
    Widget Function(AttendanceCheckInInitial state)? onInitial,
    Widget Function(AttendanceCheckInLoading state)? onLoading,
    Widget Function(AttendanceCheckInFailed state)? onFailed,
    Widget Function(AttendanceCheckInSuccess state)? onSuccess,
    Widget Function(AttendanceCheckInCanceled state)? onCanceled,

    Widget Function(AttendanceCheckInState state)? onStateBuilder,
  }) {
    final state = this;
    final defaultWidget = onStateBuilder?.call(this) ?? const SizedBox.shrink();

    if (state is AttendanceCheckInInitial) {
      return onInitial?.call(state) ?? defaultWidget;
    } else if (state is AttendanceCheckInLoading) {
      return onLoading?.call(state) ?? defaultWidget;
    } else if (state is AttendanceCheckInFailed) {
      return onFailed?.call(state) ?? defaultWidget;
    } else if (state is AttendanceCheckInSuccess) {
      return onSuccess?.call(state) ?? defaultWidget;
    } else if (state is AttendanceCheckInCanceled) {
      return onCanceled?.call(state) ?? defaultWidget;
    } else {
      return defaultWidget;
    }
  }
}

class AttendanceCheckInInitial extends AttendanceCheckInState {
  @override
  List<Object?> get props => [];
}

class AttendanceCheckInLoading extends AttendanceCheckInState {
  AttendanceCheckInLoading(this.body, this.headers, this.extra);

  final AttendanceCheckInBody body;
  final Map<String, String>? headers;
  final dynamic extra;

  @override
  List<Object?> get props => [body, headers, extra];
}

class AttendanceCheckInFailed extends AttendanceCheckInState {
  AttendanceCheckInFailed(this.body, this.headers, this.failure, this.extra);

  final AttendanceCheckInBody body;
  final Map<String, String>? headers;
  final MorphemeFailure failure;
  final dynamic extra;

  @override
  List<Object?> get props => [body, headers, failure, extra];
}

class AttendanceCheckInCanceled extends AttendanceCheckInState {
  AttendanceCheckInCanceled(this.extra);

  final dynamic extra;

  @override
  List<Object?> get props => [extra];
}

class AttendanceCheckInSuccess extends AttendanceCheckInState {
  AttendanceCheckInSuccess(this.body, this.headers, this.data, this.extra);

  final AttendanceCheckInBody body;
  final Map<String, String>? headers;
  final AttendanceCheckInEntity data;
  final dynamic extra;

  @override
  List<Object?> get props => [body, headers, data, extra];
}
