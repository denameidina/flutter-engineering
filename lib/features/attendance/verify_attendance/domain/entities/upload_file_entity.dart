import 'package:equatable/equatable.dart';

class UploadFileEntity extends Equatable {
  const UploadFileEntity({this.meta, this.data});

  factory UploadFileEntity.dummy() => UploadFileEntity(
    meta: MetaUploadFile.dummy(),
    data: DataUploadFile.dummy(),
  );

  final MetaUploadFile? meta;
  final DataUploadFile? data;

  UploadFileEntity copyWith({MetaUploadFile? meta, DataUploadFile? data}) {
    return UploadFileEntity(meta: meta ?? this.meta, data: data ?? this.data);
  }

  @override
  List<Object?> get props => [meta, data];
}

class MetaUploadFile extends Equatable {
  const MetaUploadFile({this.code, this.status, this.message});

  factory MetaUploadFile.dummy() =>
      MetaUploadFile(code: 200, status: 'success', message: 'File uploaded');

  final int? code;
  final String? status;
  final String? message;

  MetaUploadFile copyWith({int? code, String? status, String? message}) {
    return MetaUploadFile(
      code: code ?? this.code,
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [code, status, message];
}

class DataUploadFile extends Equatable {
  const DataUploadFile({this.url});

  factory DataUploadFile.dummy() => DataUploadFile(
    url: 'http://localhost:8080/uploads/attendance_2_1771550079.png',
  );

  final String? url;

  DataUploadFile copyWith({String? url}) {
    return DataUploadFile(url: url ?? this.url);
  }

  @override
  List<Object?> get props => [url];
}
