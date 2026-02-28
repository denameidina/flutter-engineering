// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'dart:io';
import 'package:morpheme_flutter_lite/features/profile/profile/mapper.dart';
import 'package:morpheme_flutter_lite/features/profile/profile/data/models/response/profile_response.dart'
    as response_profile;
import 'package:morpheme_flutter_lite/features/profile/profile/domain/entities/profile_entity.dart'
    as entity_profile;
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

String readJsonFile(String filePath) => File(filePath).readAsStringSync();

Future<void> main() async {
  initializeDateFormatting();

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
  final Map<String, dynamic> map = {
    "data": {
      "avatar_url": "string",
      "company_id": 0,
      "created_at": "string",
      "division": "string",
      "email": "string",
      "full_name": "string",
      "id": 0,
      "nip": "string",
      "role": "string",
      "updated_at": "string",
    },
    "meta": {"code": 0, "message": "string", "status": "string"},
  };

  test('mapper response model to ProfileEntity entity', () async {
    expect(responseProfile.toEntity(), isA<entity_profile.ProfileEntity>());
  });

  group('fromJson', () {
    test('should return a valid model when the JSON is real data', () async {
      // arrange
      final json = readJsonFile(
        'test/features/profile/profile_test/json/profile_success.json',
      );
      // act
      final result = response_profile.ProfileResponse.fromJson(json);
      // assert
      expect(result, responseProfile);
    });
  });

  group('fromMap', () {
    test(
      'should return a valid model when the Map is an map of response model',
      () async {
        // act
        final result = response_profile.ProfileResponse.fromMap(map);
        // assert
        expect(result, responseProfile);
      },
    );
  });

  group('toMap', () {
    test('should return a map containing the proper model', () async {
      // act
      final result = responseProfile.toMap();
      // assert
      expect(result, map);
    });
  });

  group('toJson', () {
    test('should return a JSON String containing the proper model', () async {
      // act
      final result = responseProfile.toJson();
      // assert
      expect(result, isA<String>());
    });
  });
}
