// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'dart:io';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/mapper.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/response/upload_file_response.dart'
    as response_upload_file;
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/entities/upload_file_entity.dart'
    as entity_upload_file;
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

String readJsonFile(String filePath) => File(filePath).readAsStringSync();

Future<void> main() async {
  initializeDateFormatting();

  const responseUploadFile = response_upload_file.UploadFileResponse(
    meta: response_upload_file.MetaUploadFile(
      code: 200,
      status: 'success',
      message: 'File uploaded',
    ),
    data: response_upload_file.DataUploadFile(
      url: 'http://localhost:8080/uploads/attendance_2_1771550079.png',
    ),
  );
  final Map<String, dynamic> map = {
    "meta": {"code": 200, "status": "success", "message": "File uploaded"},
    "data": {
      "url": "http://localhost:8080/uploads/attendance_2_1771550079.png",
    },
  };

  test('mapper response model to UploadFileEntity entity', () async {
    expect(
      responseUploadFile.toEntity(),
      isA<entity_upload_file.UploadFileEntity>(),
    );
  });

  group('fromJson', () {
    test('should return a valid model when the JSON is real data', () async {
      // arrange
      final json = readJsonFile(
        'test/features/attendance/verify_attendance_test/json/upload_file_success.json',
      );
      // act
      final result = response_upload_file.UploadFileResponse.fromJson(json);
      // assert
      expect(result, responseUploadFile);
    });
  });

  group('fromMap', () {
    test(
      'should return a valid model when the Map is an map of response model',
      () async {
        // act
        final result = response_upload_file.UploadFileResponse.fromMap(map);
        // assert
        expect(result, responseUploadFile);
      },
    );
  });

  group('toMap', () {
    test('should return a map containing the proper model', () async {
      // act
      final result = responseUploadFile.toMap();
      // assert
      expect(result, map);
    });
  });

  group('toJson', () {
    test('should return a JSON String containing the proper model', () async {
      // act
      final result = responseUploadFile.toJson();
      // assert
      expect(result, isA<String>());
    });
  });
}
