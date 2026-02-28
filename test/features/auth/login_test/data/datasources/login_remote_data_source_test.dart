// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'dart:convert';

import 'package:morpheme_flutter_lite/features/auth/login/data/datasources/login_remote_data_source.dart';
import 'package:morpheme_flutter_lite/features/auth/login/data/models/body/login_body.dart'
    as body_login;
import 'package:morpheme_flutter_lite/features/auth/login/data/models/response/login_response.dart'
    as response_login;
import 'package:morpheme_flutter_lite/core/endpoints/morpheme_endpoints.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:mocktail/mocktail.dart';
import 'package:morpheme_http/morpheme_http.dart';

class MockMorphemeHttp extends Mock implements MorphemeHttp {}

Future<void> main() async {
  initializeDateFormatting();

  late MockMorphemeHttp http;
  late LoginRemoteDataSource remoteDataSource;

  final urlLogin = MorphemeEndpoints.login;
  const bodyLogin = body_login.LoginBody(
    email: 'dena@morpheme.design',
    password: 'password',
  );

  setUp(() {
    http = MockMorphemeHttp();
    remoteDataSource = LoginRemoteDataSourceImpl(http: http);
  });

  group('Login Api Remote Data Source', () {
    test('should peform fetch & return response', () async {
      // arrange
      when(
        () => http.post(
          urlLogin,
          body: bodyLogin.toMap(),
          cacheStrategy: JustAsyncStrategy(),
        ),
      ).thenAnswer((_) async => Response('{}', 200));
      // act
      final result = await remoteDataSource.login(bodyLogin);
      // assert
      verify(
        () => http.post(
          urlLogin,
          body: bodyLogin.toMap(),
          cacheStrategy: JustAsyncStrategy(),
        ),
      );
      expect(result, isA<response_login.LoginResponse>());
    });

    test('should throw a RedirectionException when the server error', () async {
      // arrange
      when(
        () => http.post(
          urlLogin,
          body: bodyLogin.toMap(),
          cacheStrategy: JustAsyncStrategy(),
        ),
      ).thenThrow(RedirectionException(statusCode: 300, jsonBody: '{}'));
      // act
      final call = remoteDataSource.login;
      // assert
      expect(() => call(bodyLogin), throwsA(isA<RedirectionException>()));
    });

    test('should throw a ClientException when the server error', () async {
      // arrange
      when(
        () => http.post(
          urlLogin,
          body: bodyLogin.toMap(),
          cacheStrategy: JustAsyncStrategy(),
        ),
      ).thenThrow(ClientException(statusCode: 400, jsonBody: '{}'));
      // act
      final call = remoteDataSource.login;
      // assert
      expect(() => call(bodyLogin), throwsA(isA<ClientException>()));
    });

    test('should throw a ServerException when the server error', () async {
      // arrange
      when(
        () => http.post(
          urlLogin,
          body: bodyLogin.toMap(),
          cacheStrategy: JustAsyncStrategy(),
        ),
      ).thenThrow(ServerException(statusCode: 500, jsonBody: '{}'));
      // act
      final call = remoteDataSource.login;
      // assert
      expect(() => call(bodyLogin), throwsA(isA<ServerException>()));
    });

    test('should throw a TimeoutException when the server error', () async {
      // arrange
      when(
        () => http.post(
          urlLogin,
          body: bodyLogin.toMap(),
          cacheStrategy: JustAsyncStrategy(),
        ),
      ).thenThrow(TimeoutException());
      // act
      final call = remoteDataSource.login;
      // assert
      expect(() => call(bodyLogin), throwsA(isA<TimeoutException>()));
    });

    test(
      'should throw a UnauthorizedException when the server error',
      () async {
        // arrange
        when(
          () => http.post(
            urlLogin,
            body: bodyLogin.toMap(),
            cacheStrategy: JustAsyncStrategy(),
          ),
        ).thenThrow(UnauthorizedException(statusCode: 401, jsonBody: '{}'));
        // act
        final call = remoteDataSource.login;
        // assert
        expect(() => call(bodyLogin), throwsA(isA<UnauthorizedException>()));
      },
    );

    test(
      'should throw a RefreshTokenException when the server error',
      () async {
        // arrange
        when(
          () => http.post(
            urlLogin,
            body: bodyLogin.toMap(),
            cacheStrategy: JustAsyncStrategy(),
          ),
        ).thenThrow(RefreshTokenException(statusCode: 401, jsonBody: '{}'));
        // act
        final call = remoteDataSource.login;
        // assert
        expect(() => call(bodyLogin), throwsA(isA<RefreshTokenException>()));
      },
    );

    test('should throw a NoInternetException when the server error', () async {
      // arrange
      when(
        () => http.post(
          urlLogin,
          body: bodyLogin.toMap(),
          cacheStrategy: JustAsyncStrategy(),
        ),
      ).thenThrow(NoInternetException());
      // act
      final call = remoteDataSource.login;
      // assert
      expect(() => call(bodyLogin), throwsA(isA<NoInternetException>()));
    });
  });
}
