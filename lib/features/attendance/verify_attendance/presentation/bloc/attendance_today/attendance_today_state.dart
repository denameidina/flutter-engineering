part of 'attendance_today_bloc.dart';

@immutable
abstract class AttendanceTodayState extends Equatable {
  bool get isInitial => this is AttendanceTodayInitial;
  bool get isLoading => this is AttendanceTodayLoading;
  bool get isFailed => this is AttendanceTodayFailed;
  bool get isSuccess => this is AttendanceTodaySuccess;
  bool get isCanceled => this is AttendanceTodayCanceled;

  bool get isNotInitial => this is! AttendanceTodayInitial;
  bool get isNotLoading => this is! AttendanceTodayLoading;
  bool get isNotFailed => this is! AttendanceTodayFailed;
  bool get isNotSuccess => this is! AttendanceTodaySuccess;
  bool get isNotCanceled => this is! AttendanceTodayCanceled;

  void when({
    void Function(AttendanceTodayInitial state)? onInitial,
    void Function(AttendanceTodayLoading state)? onLoading,
    void Function(AttendanceTodayFailed state)? onFailed,
    void Function(AttendanceTodaySuccess state)? onSuccess,
    void Function(AttendanceTodayCanceled state)? onCanceled,
  }) {
    final state = this;
    if (state is AttendanceTodayInitial) {
      onInitial?.call(state);
    } else if (state is AttendanceTodayLoading) {
      onLoading?.call(state);
    } else if (state is AttendanceTodayFailed) {
      onFailed?.call(state);
    } else if (state is AttendanceTodaySuccess) {
      onSuccess?.call(state);
    } else if (state is AttendanceTodayCanceled) {
      onCanceled?.call(state);
    }
  }

  Widget builder({
    Widget Function(AttendanceTodayInitial state)? onInitial,
    Widget Function(AttendanceTodayLoading state)? onLoading,
    Widget Function(AttendanceTodayFailed state)? onFailed,
    Widget Function(AttendanceTodaySuccess state)? onSuccess,
    Widget Function(AttendanceTodayCanceled state)? onCanceled,

    Widget Function(AttendanceTodayState state)? onStateBuilder,
  }) {
    final state = this;
    final defaultWidget = onStateBuilder?.call(this) ?? const SizedBox.shrink();

    if (state is AttendanceTodayInitial) {
      return onInitial?.call(state) ?? defaultWidget;
    } else if (state is AttendanceTodayLoading) {
      return onLoading?.call(state) ?? defaultWidget;
    } else if (state is AttendanceTodayFailed) {
      return onFailed?.call(state) ?? defaultWidget;
    } else if (state is AttendanceTodaySuccess) {
      return onSuccess?.call(state) ?? defaultWidget;
    } else if (state is AttendanceTodayCanceled) {
      return onCanceled?.call(state) ?? defaultWidget;
    } else {
      return defaultWidget;
    }
  }
}

class AttendanceTodayInitial extends AttendanceTodayState {
  @override
  List<Object?> get props => [];
}

class AttendanceTodayLoading extends AttendanceTodayState {
  AttendanceTodayLoading(this.body, this.headers, this.extra);

  final AttendanceTodayBody body;
  final Map<String, String>? headers;
  final dynamic extra;

  @override
  List<Object?> get props => [body, headers, extra];
}

class AttendanceTodayFailed extends AttendanceTodayState {
  AttendanceTodayFailed(this.body, this.headers, this.failure, this.extra);

  final AttendanceTodayBody body;
  final Map<String, String>? headers;
  final MorphemeFailure failure;
  final dynamic extra;

  @override
  List<Object?> get props => [body, headers, failure, extra];
}

class AttendanceTodayCanceled extends AttendanceTodayState {
  AttendanceTodayCanceled(this.extra);

  final dynamic extra;

  @override
  List<Object?> get props => [extra];
}

class AttendanceTodaySuccess extends AttendanceTodayState {
  AttendanceTodaySuccess(this.body, this.headers, this.data, this.extra);

  final AttendanceTodayBody body;
  final Map<String, String>? headers;
  final AttendanceTodayEntity data;
  final dynamic extra;

  @override
  List<Object?> get props => [body, headers, data, extra];
}
