// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'dart:io';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/mapper.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/response/detail_company_response.dart'
    as response_detail_company;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/entities/detail_company_entity.dart'
    as entity_detail_company;
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

String readJsonFile(String filePath) => File(filePath).readAsStringSync();

Future<void> main() async {
  initializeDateFormatting();

  final responseDetailCompany = response_detail_company.DetailCompanyResponse(
    meta: response_detail_company.MetaDetailCompany(
      code: 200,
      status: 'success',
      message: 'Company details retrieved',
    ),
    data: response_detail_company.DataDetailCompany(
      id: 1,
      name: 'Nafanesia Academy',
      latitude: -7.35432497,
      longitude: 108.28736418,
      maxRadius: 50,
      createdAt: DateTime.tryParse('2026-02-13T02:37:25.000'),
      updatedAt: DateTime.tryParse('2026-02-13T02:37:25.000'),
    ),
  );
  final Map<String, dynamic> map = {
    "meta": {
      "code": 200,
      "status": "success",
      "message": "Company details retrieved",
    },
    "data": {
      "id": 1,
      "name": "Nafanesia Academy",
      "latitude": -7.35432497,
      "longitude": 108.28736418,
      "max_radius": 50,
      "created_at": DateTime.tryParse("2026-02-13 02:37:25")?.toIso8601String(),
      "updated_at": DateTime.tryParse("2026-02-13 02:37:25")?.toIso8601String(),
    },
  };

  test('mapper response model to DetailCompanyEntity entity', () async {
    expect(
      responseDetailCompany.toEntity(),
      isA<entity_detail_company.DetailCompanyEntity>(),
    );
  });

  group('fromJson', () {
    test('should return a valid model when the JSON is real data', () async {
      // arrange
      final json = readJsonFile(
        'test/features/attendance/verify_attendance_test/json/detail_company_success.json',
      );
      // act
      final result = response_detail_company.DetailCompanyResponse.fromJson(
        json,
      );
      // assert
      expect(result, responseDetailCompany);
    });
  });

  group('fromMap', () {
    test(
      'should return a valid model when the Map is an map of response model',
      () async {
        // act
        final result = response_detail_company.DetailCompanyResponse.fromMap(
          map,
        );
        // assert
        expect(result, responseDetailCompany);
      },
    );
  });

  group('toMap', () {
    test('should return a map containing the proper model', () async {
      // act
      final result = responseDetailCompany.toMap();
      // assert
      expect(result, map);
    });
  });

  group('toJson', () {
    test('should return a JSON String containing the proper model', () async {
      // act
      final result = responseDetailCompany.toJson();
      // assert
      expect(result, isA<String>());
    });
  });
}
