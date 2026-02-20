import 'dart:io';
import 'package:equatable/equatable.dart';

class UploadFileBody extends Equatable {
  const UploadFileBody({this.rawBody, this.files, this.type});

  final Map<String, dynamic>? rawBody;
  final Map<String, List<File>>? files;
  final String? type;

  Map<String, dynamic> toMap() {
    return {
      if (rawBody?.isNotEmpty ?? false) ...rawBody ?? {},
      if (type != null) 'type': type,
    };
  }

  @override
  List<Object?> get props => [rawBody, files, type];
}
