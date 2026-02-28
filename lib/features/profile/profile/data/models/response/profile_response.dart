import 'dart:convert';

import 'package:equatable/equatable.dart';

class ProfileResponse extends Equatable {
  const ProfileResponse({this.data, this.meta});

  factory ProfileResponse.fromMap(Map<String, dynamic> map) {
    return ProfileResponse(
      data: map['data'] == null ? null : DataProfile.fromMap(map['data']),
      meta: map['meta'] == null ? null : MetaProfile.fromMap(map['meta']),
    );
  }

  factory ProfileResponse.fromJson(String source) =>
      ProfileResponse.fromMap(json.decode(source));

  final DataProfile? data;
  final MetaProfile? meta;

  Map<String, dynamic> toMap() {
    return {'data': data?.toMap(), 'meta': meta?.toMap()};
  }

  String toJson() => json.encode(toMap());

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

  factory DataProfile.fromMap(Map<String, dynamic> map) {
    return DataProfile(
      avatarUrl: map['avatar_url'],
      companyId: int.tryParse(map['company_id']?.toString() ?? ''),
      createdAt: map['created_at'],
      division: map['division'],
      email: map['email'],
      fullName: map['full_name'],
      id: int.tryParse(map['id']?.toString() ?? ''),
      nip: map['nip'],
      role: map['role'],
      updatedAt: map['updated_at'],
    );
  }

  factory DataProfile.fromJson(String source) =>
      DataProfile.fromMap(json.decode(source));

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

  Map<String, dynamic> toMap() {
    return {
      'avatar_url': avatarUrl,
      'company_id': companyId,
      'created_at': createdAt,
      'division': division,
      'email': email,
      'full_name': fullName,
      'id': id,
      'nip': nip,
      'role': role,
      'updated_at': updatedAt,
    };
  }

  String toJson() => json.encode(toMap());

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

  factory MetaProfile.fromMap(Map<String, dynamic> map) {
    return MetaProfile(
      code: int.tryParse(map['code']?.toString() ?? ''),
      message: map['message'],
      status: map['status'],
    );
  }

  factory MetaProfile.fromJson(String source) =>
      MetaProfile.fromMap(json.decode(source));

  final int? code;
  final String? message;
  final String? status;

  Map<String, dynamic> toMap() {
    return {'code': code, 'message': message, 'status': status};
  }

  String toJson() => json.encode(toMap());

  @override
  List<Object?> get props => [code, message, status];
}
