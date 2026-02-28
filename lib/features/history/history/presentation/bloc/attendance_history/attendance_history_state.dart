part of 'attendance_history_bloc.dart';

@immutable
abstract class AttendanceHistoryState extends Equatable {
  bool get isInitial => this is AttendanceHistoryInitial;
  bool get isLoading => this is AttendanceHistoryLoading;
  bool get isFailed => this is AttendanceHistoryFailed;
  bool get isSuccess => this is AttendanceHistorySuccess;
  bool get isCanceled => this is AttendanceHistoryCanceled;

  bool get isNotInitial => this is! AttendanceHistoryInitial;
  bool get isNotLoading => this is! AttendanceHistoryLoading;
  bool get isNotFailed => this is! AttendanceHistoryFailed;
  bool get isNotSuccess => this is! AttendanceHistorySuccess;
  bool get isNotCanceled => this is! AttendanceHistoryCanceled;

  void when({
    void Function(AttendanceHistoryInitial state)? onInitial,
    void Function(AttendanceHistoryLoading state)? onLoading,
    void Function(AttendanceHistoryFailed state)? onFailed,
    void Function(AttendanceHistorySuccess state)? onSuccess,
    void Function(AttendanceHistoryCanceled state)? onCanceled,
  }) {
    final state = this;
    if (state is AttendanceHistoryInitial) {
      onInitial?.call(state);
    } else if (state is AttendanceHistoryLoading) {
      onLoading?.call(state);
    } else if (state is AttendanceHistoryFailed) {
      onFailed?.call(state);
    } else if (state is AttendanceHistorySuccess) {
      onSuccess?.call(state);
    } else if (state is AttendanceHistoryCanceled) {
      onCanceled?.call(state);
    }
  }

  Widget builder({
    Widget Function(AttendanceHistoryInitial state)? onInitial,
    Widget Function(AttendanceHistoryLoading state)? onLoading,
    Widget Function(AttendanceHistoryFailed state)? onFailed,
    Widget Function(AttendanceHistorySuccess state)? onSuccess,
    Widget Function(AttendanceHistoryCanceled state)? onCanceled,

    Widget Function(AttendanceHistoryState state)? onStateBuilder,
  }) {
    final state = this;
    final defaultWidget = onStateBuilder?.call(this) ?? const SizedBox.shrink();

    if (state is AttendanceHistoryInitial) {
      return onInitial?.call(state) ?? defaultWidget;
    } else if (state is AttendanceHistoryLoading) {
      return onLoading?.call(state) ?? defaultWidget;
    } else if (state is AttendanceHistoryFailed) {
      return onFailed?.call(state) ?? defaultWidget;
    } else if (state is AttendanceHistorySuccess) {
      return onSuccess?.call(state) ?? defaultWidget;
    } else if (state is AttendanceHistoryCanceled) {
      return onCanceled?.call(state) ?? defaultWidget;
    } else {
      return defaultWidget;
    }
  }
}

class AttendanceHistoryInitial extends AttendanceHistoryState {
  @override
  List<Object?> get props => [];
}

class AttendanceHistoryLoading extends AttendanceHistoryState {
  AttendanceHistoryLoading(this.body, this.headers, this.extra);

  final AttendanceHistoryBody body;
  final Map<String, String>? headers;
  final dynamic extra;

  @override
  List<Object?> get props => [body, headers, extra];
}

class AttendanceHistoryFailed extends AttendanceHistoryState {
  AttendanceHistoryFailed(this.body, this.headers, this.failure, this.extra);

  final AttendanceHistoryBody body;
  final Map<String, String>? headers;
  final MorphemeFailure failure;
  final dynamic extra;

  @override
  List<Object?> get props => [body, headers, failure, extra];
}

class AttendanceHistoryCanceled extends AttendanceHistoryState {
  AttendanceHistoryCanceled(this.extra);

  final dynamic extra;

  @override
  List<Object?> get props => [extra];
}

class AttendanceHistorySuccess extends AttendanceHistoryState {
  AttendanceHistorySuccess(this.body, this.headers, this.data, this.extra);

  final AttendanceHistoryBody body;
  final Map<String, String>? headers;
  final AttendanceHistoryEntity data;
  final dynamic extra;

  @override
  List<Object?> get props => [body, headers, data, extra];
}
