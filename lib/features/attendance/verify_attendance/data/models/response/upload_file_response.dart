import 'dart:convert';

import 'package:equatable/equatable.dart';

class UploadFileResponse extends Equatable {
  const UploadFileResponse({this.meta, this.data});

  factory UploadFileResponse.fromMap(Map<String, dynamic> map) {
    return UploadFileResponse(
      meta: map['meta'] == null ? null : MetaUploadFile.fromMap(map['meta']),
      data: map['data'] == null ? null : DataUploadFile.fromMap(map['data']),
    );
  }

  factory UploadFileResponse.fromJson(String source) =>
      UploadFileResponse.fromMap(json.decode(source));

  final MetaUploadFile? meta;
  final DataUploadFile? data;

  Map<String, dynamic> toMap() {
    return {'meta': meta?.toMap(), 'data': data?.toMap()};
  }

  String toJson() => json.encode(toMap());

  @override
  List<Object?> get props => [meta, data];
}

class MetaUploadFile extends Equatable {
  const MetaUploadFile({this.code, this.status, this.message});

  factory MetaUploadFile.fromMap(Map<String, dynamic> map) {
    return MetaUploadFile(
      code: int.tryParse(map['code']?.toString() ?? ''),
      status: map['status'],
      message: map['message'],
    );
  }

  factory MetaUploadFile.fromJson(String source) =>
      MetaUploadFile.fromMap(json.decode(source));

  final int? code;
  final String? status;
  final String? message;

  Map<String, dynamic> toMap() {
    return {'code': code, 'status': status, 'message': message};
  }

  String toJson() => json.encode(toMap());

  @override
  List<Object?> get props => [code, status, message];
}

class DataUploadFile extends Equatable {
  const DataUploadFile({this.url});

  factory DataUploadFile.fromMap(Map<String, dynamic> map) {
    return DataUploadFile(url: map['url']);
  }

  factory DataUploadFile.fromJson(String source) =>
      DataUploadFile.fromMap(json.decode(source));

  final String? url;

  Map<String, dynamic> toMap() {
    return {'url': url};
  }

  String toJson() => json.encode(toMap());

  @override
  List<Object?> get props => [url];
}
