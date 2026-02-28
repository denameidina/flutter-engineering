// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'dart:io';
import 'package:morpheme_flutter_lite/features/auth/register/mapper.dart';
import 'package:morpheme_flutter_lite/features/auth/register/data/models/response/list_company_response.dart'
    as response_list_company;
import 'package:morpheme_flutter_lite/features/auth/register/domain/entities/list_company_entity.dart'
    as entity_list_company;
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

String readJsonFile(String filePath) => File(filePath).readAsStringSync();

Future<void> main() async {
  initializeDateFormatting();

  const responseListCompany = response_list_company.ListCompanyResponse(
    data: [
      response_list_company.DataListCompany(
        createdAt: 'string',
        id: 0,
        latitude: 0.0,
        longitude: 0.0,
        maxRadius: 0,
        name: 'string',
        updatedAt: 'string',
      ),
    ],
    meta: response_list_company.MetaListCompany(
      code: 0,
      message: 'string',
      status: 'string',
    ),
  );
  final Map<String, dynamic> map = {
    "data": [
      {
        "created_at": "string",
        "id": 0,
        "latitude": 0.0,
        "longitude": 0.0,
        "max_radius": 0,
        "name": "string",
        "updated_at": "string",
      },
    ],
    "meta": {"code": 0, "message": "string", "status": "string"},
  };

  test('mapper response model to ListCompanyEntity entity', () async {
    expect(
      responseListCompany.toEntity(),
      isA<entity_list_company.ListCompanyEntity>(),
    );
  });

  group('fromJson', () {
    test('should return a valid model when the JSON is real data', () async {
      // arrange
      final json = readJsonFile(
        'test/features/auth/register_test/json/list_company_success.json',
      );
      // act
      final result = response_list_company.ListCompanyResponse.fromJson(json);
      // assert
      expect(result, responseListCompany);
    });
  });

  group('fromMap', () {
    test(
      'should return a valid model when the Map is an map of response model',
      () async {
        // act
        final result = response_list_company.ListCompanyResponse.fromMap(map);
        // assert
        expect(result, responseListCompany);
      },
    );
  });

  group('toMap', () {
    test('should return a map containing the proper model', () async {
      // act
      final result = responseListCompany.toMap();
      // assert
      expect(result, map);
    });
  });

  group('toJson', () {
    test('should return a JSON String containing the proper model', () async {
      // act
      final result = responseListCompany.toJson();
      // assert
      expect(result, isA<String>());
    });
  });
}
