// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'dart:convert';

import 'package:morpheme_flutter_lite/features/auth/register/data/datasources/register_remote_data_source.dart';
import 'package:morpheme_flutter_lite/features/auth/register/data/models/body/list_company_body.dart'
    as body_list_company;
import 'package:morpheme_flutter_lite/features/auth/register/data/models/response/list_company_response.dart'
    as response_list_company;
import 'package:morpheme_flutter_lite/features/auth/register/data/models/body/register_body.dart'
    as body_register;
import 'package:morpheme_flutter_lite/features/auth/register/data/models/response/register_response.dart'
    as response_register;
import 'package:morpheme_flutter_lite/core/endpoints/morpheme_endpoints.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:mocktail/mocktail.dart';
import 'package:morpheme_http/morpheme_http.dart';

class MockMorphemeHttp extends Mock implements MorphemeHttp {}

Future<void> main() async {
  initializeDateFormatting();

  late MockMorphemeHttp http;
  late RegisterRemoteDataSource remoteDataSource;

  final urlListCompany = MorphemeEndpoints.listCompany;
  const bodyListCompany = body_list_company.ListCompanyBody();
  final urlRegister = MorphemeEndpoints.register;
  const bodyRegister = body_register.RegisterBody(
    companyId: 0,
    division: 'string',
    email: 'string',
    fullName: 'string',
    nip: 'string',
    password: 'string',
  );

  setUp(() {
    http = MockMorphemeHttp();
    remoteDataSource = RegisterRemoteDataSourceImpl(http: http);
  });

  group('ListCompany Api Remote Data Source', () {
    test('should peform fetch & return response', () async {
      // arrange
      when(
        () => http.get(
          urlListCompany,
          body: bodyListCompany.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenAnswer((_) async => Response('{}', 200));
      // act
      final result = await remoteDataSource.listCompany(bodyListCompany);
      // assert
      verify(
        () => http.get(
          urlListCompany,
          body: bodyListCompany.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      );
      expect(result, isA<response_list_company.ListCompanyResponse>());
    });

    test('should throw a RedirectionException when the server error', () async {
      // arrange
      when(
        () => http.get(
          urlListCompany,
          body: bodyListCompany.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenThrow(RedirectionException(statusCode: 300, jsonBody: '{}'));
      // act
      final call = remoteDataSource.listCompany;
      // assert
      expect(() => call(bodyListCompany), throwsA(isA<RedirectionException>()));
    });

    test('should throw a ClientException when the server error', () async {
      // arrange
      when(
        () => http.get(
          urlListCompany,
          body: bodyListCompany.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenThrow(ClientException(statusCode: 400, jsonBody: '{}'));
      // act
      final call = remoteDataSource.listCompany;
      // assert
      expect(() => call(bodyListCompany), throwsA(isA<ClientException>()));
    });

    test('should throw a ServerException when the server error', () async {
      // arrange
      when(
        () => http.get(
          urlListCompany,
          body: bodyListCompany.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenThrow(ServerException(statusCode: 500, jsonBody: '{}'));
      // act
      final call = remoteDataSource.listCompany;
      // assert
      expect(() => call(bodyListCompany), throwsA(isA<ServerException>()));
    });

    test('should throw a TimeoutException when the server error', () async {
      // arrange
      when(
        () => http.get(
          urlListCompany,
          body: bodyListCompany.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenThrow(TimeoutException());
      // act
      final call = remoteDataSource.listCompany;
      // assert
      expect(() => call(bodyListCompany), throwsA(isA<TimeoutException>()));
    });

    test(
      'should throw a UnauthorizedException when the server error',
      () async {
        // arrange
        when(
          () => http.get(
            urlListCompany,
            body: bodyListCompany.toMap(),
            cacheStrategy: AsyncOrCacheStrategy(),
          ),
        ).thenThrow(UnauthorizedException(statusCode: 401, jsonBody: '{}'));
        // act
        final call = remoteDataSource.listCompany;
        // assert
        expect(
          () => call(bodyListCompany),
          throwsA(isA<UnauthorizedException>()),
        );
      },
    );

    test(
      'should throw a RefreshTokenException when the server error',
      () async {
        // arrange
        when(
          () => http.get(
            urlListCompany,
            body: bodyListCompany.toMap(),
            cacheStrategy: AsyncOrCacheStrategy(),
          ),
        ).thenThrow(RefreshTokenException(statusCode: 401, jsonBody: '{}'));
        // act
        final call = remoteDataSource.listCompany;
        // assert
        expect(
          () => call(bodyListCompany),
          throwsA(isA<RefreshTokenException>()),
        );
      },
    );

    test('should throw a NoInternetException when the server error', () async {
      // arrange
      when(
        () => http.get(
          urlListCompany,
          body: bodyListCompany.toMap(),
          cacheStrategy: AsyncOrCacheStrategy(),
        ),
      ).thenThrow(NoInternetException());
      // act
      final call = remoteDataSource.listCompany;
      // assert
      expect(() => call(bodyListCompany), throwsA(isA<NoInternetException>()));
    });
  });

  group('Register Api Remote Data Source', () {
    test('should peform fetch & return response', () async {
      // arrange
      when(
        () => http.post(
          urlRegister,
          body: bodyRegister.toMap(),
          cacheStrategy: JustAsyncStrategy(),
        ),
      ).thenAnswer((_) async => Response('{}', 200));
      // act
      final result = await remoteDataSource.register(bodyRegister);
      // assert
      verify(
        () => http.post(
          urlRegister,
          body: bodyRegister.toMap(),
          cacheStrategy: JustAsyncStrategy(),
        ),
      );
      expect(result, isA<response_register.RegisterResponse>());
    });

    test('should throw a RedirectionException when the server error', () async {
      // arrange
      when(
        () => http.post(
          urlRegister,
          body: bodyRegister.toMap(),
          cacheStrategy: JustAsyncStrategy(),
        ),
      ).thenThrow(RedirectionException(statusCode: 300, jsonBody: '{}'));
      // act
      final call = remoteDataSource.register;
      // assert
      expect(() => call(bodyRegister), throwsA(isA<RedirectionException>()));
    });

    test('should throw a ClientException when the server error', () async {
      // arrange
      when(
        () => http.post(
          urlRegister,
          body: bodyRegister.toMap(),
          cacheStrategy: JustAsyncStrategy(),
        ),
      ).thenThrow(ClientException(statusCode: 400, jsonBody: '{}'));
      // act
      final call = remoteDataSource.register;
      // assert
      expect(() => call(bodyRegister), throwsA(isA<ClientException>()));
    });

    test('should throw a ServerException when the server error', () async {
      // arrange
      when(
        () => http.post(
          urlRegister,
          body: bodyRegister.toMap(),
          cacheStrategy: JustAsyncStrategy(),
        ),
      ).thenThrow(ServerException(statusCode: 500, jsonBody: '{}'));
      // act
      final call = remoteDataSource.register;
      // assert
      expect(() => call(bodyRegister), throwsA(isA<ServerException>()));
    });

    test('should throw a TimeoutException when the server error', () async {
      // arrange
      when(
        () => http.post(
          urlRegister,
          body: bodyRegister.toMap(),
          cacheStrategy: JustAsyncStrategy(),
        ),
      ).thenThrow(TimeoutException());
      // act
      final call = remoteDataSource.register;
      // assert
      expect(() => call(bodyRegister), throwsA(isA<TimeoutException>()));
    });

    test(
      'should throw a UnauthorizedException when the server error',
      () async {
        // arrange
        when(
          () => http.post(
            urlRegister,
            body: bodyRegister.toMap(),
            cacheStrategy: JustAsyncStrategy(),
          ),
        ).thenThrow(UnauthorizedException(statusCode: 401, jsonBody: '{}'));
        // act
        final call = remoteDataSource.register;
        // assert
        expect(() => call(bodyRegister), throwsA(isA<UnauthorizedException>()));
      },
    );

    test(
      'should throw a RefreshTokenException when the server error',
      () async {
        // arrange
        when(
          () => http.post(
            urlRegister,
            body: bodyRegister.toMap(),
            cacheStrategy: JustAsyncStrategy(),
          ),
        ).thenThrow(RefreshTokenException(statusCode: 401, jsonBody: '{}'));
        // act
        final call = remoteDataSource.register;
        // assert
        expect(() => call(bodyRegister), throwsA(isA<RefreshTokenException>()));
      },
    );

    test('should throw a NoInternetException when the server error', () async {
      // arrange
      when(
        () => http.post(
          urlRegister,
          body: bodyRegister.toMap(),
          cacheStrategy: JustAsyncStrategy(),
        ),
      ).thenThrow(NoInternetException());
      // act
      final call = remoteDataSource.register;
      // assert
      expect(() => call(bodyRegister), throwsA(isA<NoInternetException>()));
    });
  });
}
