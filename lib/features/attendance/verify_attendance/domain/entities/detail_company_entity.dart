import 'package:equatable/equatable.dart';

class DetailCompanyEntity extends Equatable {
  const DetailCompanyEntity({this.meta, this.data});

  factory DetailCompanyEntity.dummy() => DetailCompanyEntity(
    meta: MetaDetailCompany.dummy(),
    data: DataDetailCompany.dummy(),
  );

  final MetaDetailCompany? meta;
  final DataDetailCompany? data;

  DetailCompanyEntity copyWith({
    MetaDetailCompany? meta,
    DataDetailCompany? data,
  }) {
    return DetailCompanyEntity(
      meta: meta ?? this.meta,
      data: data ?? this.data,
    );
  }

  @override
  List<Object?> get props => [meta, data];
}

class MetaDetailCompany extends Equatable {
  const MetaDetailCompany({this.code, this.status, this.message});

  factory MetaDetailCompany.dummy() => MetaDetailCompany(
    code: 200,
    status: 'success',
    message: 'Company details retrieved',
  );

  final int? code;
  final String? status;
  final String? message;

  MetaDetailCompany copyWith({int? code, String? status, String? message}) {
    return MetaDetailCompany(
      code: code ?? this.code,
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }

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

  factory DataDetailCompany.dummy() => DataDetailCompany(
    id: 1,
    name: 'Nafanesia Academy',
    latitude: -7.35432497,
    longitude: 108.28736418,
    maxRadius: 50,
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );

  final int? id;
  final String? name;
  final double? latitude;
  final double? longitude;
  final int? maxRadius;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  DataDetailCompany copyWith({
    int? id,
    String? name,
    double? latitude,
    double? longitude,
    int? maxRadius,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return DataDetailCompany(
      id: id ?? this.id,
      name: name ?? this.name,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      maxRadius: maxRadius ?? this.maxRadius,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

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
