part of 'upload_file_bloc.dart';

@immutable
abstract class UploadFileState extends Equatable {
  bool get isInitial => this is UploadFileInitial;
  bool get isLoading => this is UploadFileLoading;
  bool get isFailed => this is UploadFileFailed;
  bool get isSuccess => this is UploadFileSuccess;
  bool get isCanceled => this is UploadFileCanceled;

  bool get isNotInitial => this is! UploadFileInitial;
  bool get isNotLoading => this is! UploadFileLoading;
  bool get isNotFailed => this is! UploadFileFailed;
  bool get isNotSuccess => this is! UploadFileSuccess;
  bool get isNotCanceled => this is! UploadFileCanceled;

  void when({
    void Function(UploadFileInitial state)? onInitial,
    void Function(UploadFileLoading state)? onLoading,
    void Function(UploadFileFailed state)? onFailed,
    void Function(UploadFileSuccess state)? onSuccess,
    void Function(UploadFileCanceled state)? onCanceled,
  }) {
    final state = this;
    if (state is UploadFileInitial) {
      onInitial?.call(state);
    } else if (state is UploadFileLoading) {
      onLoading?.call(state);
    } else if (state is UploadFileFailed) {
      onFailed?.call(state);
    } else if (state is UploadFileSuccess) {
      onSuccess?.call(state);
    } else if (state is UploadFileCanceled) {
      onCanceled?.call(state);
    }
  }

  Widget builder({
    Widget Function(UploadFileInitial state)? onInitial,
    Widget Function(UploadFileLoading state)? onLoading,
    Widget Function(UploadFileFailed state)? onFailed,
    Widget Function(UploadFileSuccess state)? onSuccess,
    Widget Function(UploadFileCanceled state)? onCanceled,

    Widget Function(UploadFileState state)? onStateBuilder,
  }) {
    final state = this;
    final defaultWidget = onStateBuilder?.call(this) ?? const SizedBox.shrink();

    if (state is UploadFileInitial) {
      return onInitial?.call(state) ?? defaultWidget;
    } else if (state is UploadFileLoading) {
      return onLoading?.call(state) ?? defaultWidget;
    } else if (state is UploadFileFailed) {
      return onFailed?.call(state) ?? defaultWidget;
    } else if (state is UploadFileSuccess) {
      return onSuccess?.call(state) ?? defaultWidget;
    } else if (state is UploadFileCanceled) {
      return onCanceled?.call(state) ?? defaultWidget;
    } else {
      return defaultWidget;
    }
  }
}

class UploadFileInitial extends UploadFileState {
  @override
  List<Object?> get props => [];
}

class UploadFileLoading extends UploadFileState {
  UploadFileLoading(this.body, this.headers, this.extra);

  final UploadFileBody body;
  final Map<String, String>? headers;
  final dynamic extra;

  @override
  List<Object?> get props => [body, headers, extra];
}

class UploadFileFailed extends UploadFileState {
  UploadFileFailed(this.body, this.headers, this.failure, this.extra);

  final UploadFileBody body;
  final Map<String, String>? headers;
  final MorphemeFailure failure;
  final dynamic extra;

  @override
  List<Object?> get props => [body, headers, failure, extra];
}

class UploadFileCanceled extends UploadFileState {
  UploadFileCanceled(this.extra);

  final dynamic extra;

  @override
  List<Object?> get props => [extra];
}

class UploadFileSuccess extends UploadFileState {
  UploadFileSuccess(this.body, this.headers, this.data, this.extra);

  final UploadFileBody body;
  final Map<String, String>? headers;
  final UploadFileEntity data;
  final dynamic extra;

  @override
  List<Object?> get props => [body, headers, data, extra];
}
