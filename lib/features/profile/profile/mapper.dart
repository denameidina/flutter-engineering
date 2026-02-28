import 'data/models/response/profile_response.dart' as profile_response;
import 'domain/entities/profile_entity.dart' as profile_entity;

extension ProfileResponseMapper on profile_response.ProfileResponse {
  profile_entity.ProfileEntity toEntity() => profile_entity.ProfileEntity(
    data: data?.toEntity(),
    meta: meta?.toEntity(),
  );
}

extension ProfileEntityMapper on profile_entity.ProfileEntity {
  profile_response.ProfileResponse toResponse() =>
      profile_response.ProfileResponse(
        data: data?.toResponse(),
        meta: meta?.toResponse(),
      );
}

extension DataProfileResponseMapper on profile_response.DataProfile {
  profile_entity.DataProfile toEntity() => profile_entity.DataProfile(
    avatarUrl: avatarUrl,
    companyId: companyId,
    createdAt: createdAt,
    division: division,
    email: email,
    fullName: fullName,
    id: id,
    nip: nip,
    role: role,
    updatedAt: updatedAt,
  );
}

extension DataProfileEntityMapper on profile_entity.DataProfile {
  profile_response.DataProfile toResponse() => profile_response.DataProfile(
    avatarUrl: avatarUrl,
    companyId: companyId,
    createdAt: createdAt,
    division: division,
    email: email,
    fullName: fullName,
    id: id,
    nip: nip,
    role: role,
    updatedAt: updatedAt,
  );
}

extension MetaProfileResponseMapper on profile_response.MetaProfile {
  profile_entity.MetaProfile toEntity() =>
      profile_entity.MetaProfile(code: code, message: message, status: status);
}

extension MetaProfileEntityMapper on profile_entity.MetaProfile {
  profile_response.MetaProfile toResponse() => profile_response.MetaProfile(
    code: code,
    message: message,
    status: status,
  );
}
