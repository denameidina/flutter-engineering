// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:morpheme_flutter_lite/features/profile/profile/mapper.dart';
import 'package:morpheme_flutter_lite/features/profile/profile/data/models/response/profile_response.dart'
    as response_profile;
import 'package:morpheme_flutter_lite/features/profile/profile/domain/entities/profile_entity.dart'
    as entity_profile;
import 'package:flutter_test/flutter_test.dart';

Future<void> main() async {
  test('mapper response model to entity Profile', () {
    const responseProfile = response_profile.ProfileResponse(
      data: response_profile.DataProfile(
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
      ),
      meta: response_profile.MetaProfile(
        code: 0,
        message: 'string',
        status: 'string',
      ),
    );
    const entityProfile = entity_profile.ProfileEntity(
      data: entity_profile.DataProfile(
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
      ),
      meta: entity_profile.MetaProfile(
        code: 0,
        message: 'string',
        status: 'string',
      ),
    );

    expect(responseProfile.toEntity(), entityProfile);
  });

  test('mapper entity to response model Profile', () {
    const responseProfile = response_profile.ProfileResponse(
      data: response_profile.DataProfile(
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
      ),
      meta: response_profile.MetaProfile(
        code: 0,
        message: 'string',
        status: 'string',
      ),
    );
    const entityProfile = entity_profile.ProfileEntity(
      data: entity_profile.DataProfile(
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
      ),
      meta: entity_profile.MetaProfile(
        code: 0,
        message: 'string',
        status: 'string',
      ),
    );

    expect(entityProfile.toResponse(), responseProfile);
  });
}
