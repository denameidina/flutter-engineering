import 'package:equatable/equatable.dart';

class ProfileEntity extends Equatable {
  const ProfileEntity({this.data, this.meta});

  factory ProfileEntity.dummy() =>
      ProfileEntity(data: DataProfile.dummy(), meta: MetaProfile.dummy());

  final DataProfile? data;
  final MetaProfile? meta;

  ProfileEntity copyWith({DataProfile? data, MetaProfile? meta}) {
    return ProfileEntity(data: data ?? this.data, meta: meta ?? this.meta);
  }

  @override
  List<Object?> get props => [data, meta];
}

class DataProfile extends Equatable {
  const DataProfile({
    this.avatarUrl,
    this.companyId,
    this.createdAt,
    this.division,
    this.email,
    this.fullName,
    this.id,
    this.nip,
    this.role,
    this.updatedAt,
  });

  factory DataProfile.dummy() => DataProfile(
    avatarUrl: 'string',
    companyId: 0,
    createdAt: 'string',
    division: 'string',
    email: 'string',
    fullName: 'string',
    id: 0,
    nip: 'string',
    role: 'string',
    updatedAt: 'string',
  );

  final String? avatarUrl;
  final int? companyId;
  final String? createdAt;
  final String? division;
  final String? email;
  final String? fullName;
  final int? id;
  final String? nip;
  final String? role;
  final String? updatedAt;

  DataProfile copyWith({
    String? avatarUrl,
    int? companyId,
    String? createdAt,
    String? division,
    String? email,
    String? fullName,
    int? id,
    String? nip,
    String? role,
    String? updatedAt,
  }) {
    return DataProfile(
      avatarUrl: avatarUrl ?? this.avatarUrl,
      companyId: companyId ?? this.companyId,
      createdAt: createdAt ?? this.createdAt,
      division: division ?? this.division,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      id: id ?? this.id,
      nip: nip ?? this.nip,
      role: role ?? this.role,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
    avatarUrl,
    companyId,
    createdAt,
    division,
    email,
    fullName,
    id,
    nip,
    role,
    updatedAt,
  ];
}

class MetaProfile extends Equatable {
  const MetaProfile({this.code, this.message, this.status});

  factory MetaProfile.dummy() =>
      MetaProfile(code: 0, message: 'string', status: 'string');

  final int? code;
  final String? message;
  final String? status;

  MetaProfile copyWith({int? code, String? message, String? status}) {
    return MetaProfile(
      code: code ?? this.code,
      message: message ?? this.message,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [code, message, status];
}
