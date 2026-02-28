// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'dart:io';
import 'package:morpheme_flutter_lite/features/auth/login/mapper.dart';
import 'package:morpheme_flutter_lite/features/auth/login/data/models/response/login_response.dart'
    as response_login;
import 'package:morpheme_flutter_lite/features/auth/login/domain/entities/login_entity.dart'
    as entity_login;
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

String readJsonFile(String filePath) => File(filePath).readAsStringSync();

Future<void> main() async {
  initializeDateFormatting();

  const responseLogin = response_login.LoginResponse(
    data: response_login.DataLogin(
      user: response_login.UserLogin(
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
      token: 'string',
    ),
    meta: response_login.MetaLogin(
      code: 0,
      message: 'string',
      status: 'string',
    ),
  );
  final Map<String, dynamic> map = {
    "data": {
      "token": "string",
      "user": {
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
    },
    "meta": {"code": 0, "message": "string", "status": "string"},
  };

  test('mapper response model to LoginEntity entity', () async {
    expect(responseLogin.toEntity(), isA<entity_login.LoginEntity>());
  });

  group('fromJson', () {
    test('should return a valid model when the JSON is real data', () async {
      // arrange
      final json = readJsonFile(
        'test/features/auth/login_test/json/login_success.json',
      );
      // act
      final result = response_login.LoginResponse.fromJson(json);
      // assert
      expect(result, responseLogin);
    });
  });

  group('fromMap', () {
    test(
      'should return a valid model when the Map is an map of response model',
      () async {
        // act
        final result = response_login.LoginResponse.fromMap(map);
        // assert
        expect(result, responseLogin);
      },
    );
  });

  group('toMap', () {
    test('should return a map containing the proper model', () async {
      // act
      final result = responseLogin.toMap();
      // assert
      expect(result, map);
    });
  });

  group('toJson', () {
    test('should return a JSON String containing the proper model', () async {
      // act
      final result = responseLogin.toJson();
      // assert
      expect(result, isA<String>());
    });
  });
}
