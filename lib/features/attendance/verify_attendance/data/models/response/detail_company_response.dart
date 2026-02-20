import 'dart:convert';

import 'package:equatable/equatable.dart';

class DetailCompanyResponse extends Equatable {
  const DetailCompanyResponse({this.meta, this.data});

  factory DetailCompanyResponse.fromMap(Map<String, dynamic> map) {
    return DetailCompanyResponse(
      meta: map['meta'] == null ? null : MetaDetailCompany.fromMap(map['meta']),
      data: map['data'] == null ? null : DataDetailCompany.fromMap(map['data']),
    );
  }

  factory DetailCompanyResponse.fromJson(String source) =>
      DetailCompanyResponse.fromMap(json.decode(source));

  final MetaDetailCompany? meta;
  final DataDetailCompany? data;

  Map<String, dynamic> toMap() {
    return {'meta': meta?.toMap(), 'data': data?.toMap()};
  }

  String toJson() => json.encode(toMap());

  @override
  List<Object?> get props => [meta, data];
}

class MetaDetailCompany extends Equatable {
  const MetaDetailCompany({this.code, this.status, this.message});

  factory MetaDetailCompany.fromMap(Map<String, dynamic> map) {
    return MetaDetailCompany(
      code: int.tryParse(map['code']?.toString() ?? ''),
      status: map['status'],
      message: map['message'],
    );
  }

  factory MetaDetailCompany.fromJson(String source) =>
      MetaDetailCompany.fromMap(json.decode(source));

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

class DataDetailCompany extends Equatable {
  const DataDetailCompany({
    this.id,
    this.name,
    this.latitude,
    this.longitude,
    this.maxRadius,
    this.createdAt,
    this.updatedAt,
  });

  factory DataDetailCompany.fromMap(Map<String, dynamic> map) {
    return DataDetailCompany(
      id: int.tryParse(map['id']?.toString() ?? ''),
      name: map['name'],
      latitude: double.tryParse(map['latitude']?.toString() ?? ''),
      longitude: double.tryParse(map['longitude']?.toString() ?? ''),
      maxRadius: int.tryParse(map['max_radius']?.toString() ?? ''),
      createdAt: DateTime.tryParse(map['created_at'] ?? ''),
      updatedAt: DateTime.tryParse(map['updated_at'] ?? ''),
    );
  }

  factory DataDetailCompany.fromJson(String source) =>
      DataDetailCompany.fromMap(json.decode(source));

  final int? id;
  final String? name;
  final double? latitude;
  final double? longitude;
  final int? maxRadius;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'latitude': latitude,
      'longitude': longitude,
      'max_radius': maxRadius,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  String toJson() => json.encode(toMap());

  @override
  List<Object?> get props => [
    id,
    name,
    latitude,
    longitude,
    maxRadius,
    createdAt,
    updatedAt,
  ];
}
