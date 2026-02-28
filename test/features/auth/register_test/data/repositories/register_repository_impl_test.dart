// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:morpheme_flutter_lite/features/auth/register/data/datasources/register_remote_data_source.dart';
import 'package:morpheme_flutter_lite/features/auth/register/data/repositories/register_repository_impl.dart';
import 'package:morpheme_flutter_lite/features/auth/register/data/models/body/list_company_body.dart'
    as body_list_company;
import 'package:morpheme_flutter_lite/features/auth/register/data/models/response/list_company_response.dart'
    as response_list_company;
import 'package:morpheme_flutter_lite/features/auth/register/domain/entities/list_company_entity.dart'
    as entity_list_company;
import 'package:morpheme_flutter_lite/features/auth/register/data/models/body/register_body.dart'
    as body_register;
import 'package:morpheme_flutter_lite/features/auth/register/data/models/response/register_response.dart'
    as response_register;
import 'package:morpheme_flutter_lite/features/auth/register/domain/entities/register_entity.dart'
    as entity_register;
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:morpheme_http/morpheme_http.dart';

class MockRemoteDataSource extends Mock implements RegisterRemoteDataSource {}

Future<void> main() async {
  late MockRemoteDataSource mockRemoteDatasource;
  late RegisterRepositoryImpl repository;

  setUp(() {
    mockRemoteDatasource = MockRemoteDataSource();
    repository = RegisterRepositoryImpl(remoteDataSource: mockRemoteDatasource);
  });

  group('ListCompany Api Repository', () {
    const bodyListCompany = body_list_company.ListCompanyBody();

    test(
      'should return response data when the call to remote data source is successful',
      () async {
        // arrange
        when(
          () => mockRemoteDatasource.listCompany(bodyListCompany),
        ).thenAnswer((_) async => response_list_company.ListCompanyResponse());
        // act
        final result = await repository.listCompany(bodyListCompany);
        // assert
        verify(() => mockRemoteDatasource.listCompany(bodyListCompany));
        expect(
          result,
          isA<Right<MorphemeFailure, entity_list_company.ListCompanyEntity>>(),
        );
      },
    );

    test(
      'should return redirection exception when the call to remote data source is unsuccessful',
      () async {
        final exception = RedirectionException(statusCode: 300, jsonBody: '{}');
        final failure = RedirectionFailure(
          exception.toString(),
          statusCode: 300,
          jsonBody: '{}',
        );
        // arrange
        when(
          () => mockRemoteDatasource.listCompany(bodyListCompany),
        ).thenThrow(exception);
        // act
        final result = await repository.listCompany(bodyListCompany);
        // assert
        verify(() => mockRemoteDatasource.listCompany(bodyListCompany));
        expect(result, equals(Left(failure)));
      },
    );

    test(
      'should return client failure when the call to remote data source is unsuccessful',
      () async {
        final exception = ClientException(statusCode: 400, jsonBody: '{}');
        final failure = ClientFailure(
          exception.toString(),
          statusCode: 400,
          jsonBody: '{}',
        );
        // arrange
        when(
          () => mockRemoteDatasource.listCompany(bodyListCompany),
        ).thenThrow(exception);
        // act
        final result = await repository.listCompany(bodyListCompany);
        // assert
        verify(() => mockRemoteDatasource.listCompany(bodyListCompany));
        expect(result, equals(Left(failure)));
      },
    );

    test(
      'should return server failure when the call to remote data source is unsuccessful',
      () async {
        final exception = ServerException(statusCode: 500, jsonBody: '{}');
        final failure = ServerFailure(
          exception.toString(),
          statusCode: 500,
          jsonBody: '{}',
        );
        // arrange
        when(
          () => mockRemoteDatasource.listCompany(bodyListCompany),
        ).thenThrow(exception);
        // act
        final result = await repository.listCompany(bodyListCompany);
        // assert
        verify(() => mockRemoteDatasource.listCompany(bodyListCompany));
        expect(result, equals(Left(failure)));
      },
    );

    test(
      'should return unauthorized failure when the call to remote data source is unsuccessful',
      () async {
        final exception = UnauthorizedException(
          statusCode: 401,
          jsonBody: '{}',
        );
        final failure = UnauthorizedFailure(
          exception.toString(),
          statusCode: 401,
          jsonBody: '{}',
        );
        // arrange
        when(
          () => mockRemoteDatasource.listCompany(bodyListCompany),
        ).thenThrow(exception);
        // act
        final result = await repository.listCompany(bodyListCompany);
        // assert
        verify(() => mockRemoteDatasource.listCompany(bodyListCompany));
        expect(result, equals(Left(failure)));
      },
    );

    test(
      'should return timeout failure when the call to remote data source is unsuccessful',
      () async {
        final exception = TimeoutException();
        final failure = TimeoutFailure(exception.toString());
        // arrange
        when(
          () => mockRemoteDatasource.listCompany(bodyListCompany),
        ).thenThrow(exception);
        // act
        final result = await repository.listCompany(bodyListCompany);
        // assert
        verify(() => mockRemoteDatasource.listCompany(bodyListCompany));
        expect(result, equals(Left(failure)));
      },
    );

    test(
      'should return internal failure when the call to remote data source is unsuccessful',
      () async {
        final exception = InternalException();
        final failure = InternalFailure(exception.toString());
        // arrange
        when(
          () => mockRemoteDatasource.listCompany(bodyListCompany),
        ).thenThrow(exception);
        // act
        final result = await repository.listCompany(bodyListCompany);
        // assert
        verify(() => mockRemoteDatasource.listCompany(bodyListCompany));
        expect(result, equals(Left(failure)));
      },
    );

    test(
      'should return no internet failure when the call to remote data source is unsuccessful',
      () async {
        final exception = NoInternetException();
        final failure = NoInternetFailure(exception.toString());
        // arrange
        when(
          () => mockRemoteDatasource.listCompany(bodyListCompany),
        ).thenThrow(exception);
        // act
        final result = await repository.listCompany(bodyListCompany);
        // assert
        verify(() => mockRemoteDatasource.listCompany(bodyListCompany));
        expect(result, equals(Left(failure)));
      },
    );

    test(
      'should return internal failure when the call to remote data source is unknown exception',
      () async {
        final exception = Exception('unknown');
        final failure = InternalFailure(exception.toString());
        // arrange
        when(
          () => mockRemoteDatasource.listCompany(bodyListCompany),
        ).thenThrow(exception);
        // act
        final result = await repository.listCompany(bodyListCompany);
        // assert
        verify(() => mockRemoteDatasource.listCompany(bodyListCompany));
        expect(result, equals(Left(failure)));
      },
    );
  });

  group('Register Api Repository', () {
    const bodyRegister = body_register.RegisterBody(
      companyId: 0,
      division: 'string',
      email: 'string',
      fullName: 'string',
      nip: 'string',
      password: 'string',
    );

    test(
      'should return response data when the call to remote data source is successful',
      () async {
        // arrange
        when(
          () => mockRemoteDatasource.register(bodyRegister),
        ).thenAnswer((_) async => response_register.RegisterResponse());
        // act
        final result = await repository.register(bodyRegister);
        // assert
        verify(() => mockRemoteDatasource.register(bodyRegister));
        expect(
          result,
          isA<Right<MorphemeFailure, entity_register.RegisterEntity>>(),
        );
      },
    );

    test(
      'should return redirection exception when the call to remote data source is unsuccessful',
      () async {
        final exception = RedirectionException(statusCode: 300, jsonBody: '{}');
        final failure = RedirectionFailure(
          exception.toString(),
          statusCode: 300,
          jsonBody: '{}',
        );
        // arrange
        when(
          () => mockRemoteDatasource.register(bodyRegister),
        ).thenThrow(exception);
        // act
        final result = await repository.register(bodyRegister);
        // assert
        verify(() => mockRemoteDatasource.register(bodyRegister));
        expect(result, equals(Left(failure)));
      },
    );

    test(
      'should return client failure when the call to remote data source is unsuccessful',
      () async {
        final exception = ClientException(statusCode: 400, jsonBody: '{}');
        final failure = ClientFailure(
          exception.toString(),
          statusCode: 400,
          jsonBody: '{}',
        );
        // arrange
        when(
          () => mockRemoteDatasource.register(bodyRegister),
        ).thenThrow(exception);
        // act
        final result = await repository.register(bodyRegister);
        // assert
        verify(() => mockRemoteDatasource.register(bodyRegister));
        expect(result, equals(Left(failure)));
      },
    );

    test(
      'should return server failure when the call to remote data source is unsuccessful',
      () async {
        final exception = ServerException(statusCode: 500, jsonBody: '{}');
        final failure = ServerFailure(
          exception.toString(),
          statusCode: 500,
          jsonBody: '{}',
        );
        // arrange
        when(
          () => mockRemoteDatasource.register(bodyRegister),
        ).thenThrow(exception);
        // act
        final result = await repository.register(bodyRegister);
        // assert
        verify(() => mockRemoteDatasource.register(bodyRegister));
        expect(result, equals(Left(failure)));
      },
    );

    test(
      'should return unauthorized failure when the call to remote data source is unsuccessful',
      () async {
        final exception = UnauthorizedException(
          statusCode: 401,
          jsonBody: '{}',
        );
        final failure = UnauthorizedFailure(
          exception.toString(),
          statusCode: 401,
          jsonBody: '{}',
        );
        // arrange
        when(
          () => mockRemoteDatasource.register(bodyRegister),
        ).thenThrow(exception);
        // act
        final result = await repository.register(bodyRegister);
        // assert
        verify(() => mockRemoteDatasource.register(bodyRegister));
        expect(result, equals(Left(failure)));
      },
    );

    test(
      'should return timeout failure when the call to remote data source is unsuccessful',
      () async {
        final exception = TimeoutException();
        final failure = TimeoutFailure(exception.toString());
        // arrange
        when(
          () => mockRemoteDatasource.register(bodyRegister),
        ).thenThrow(exception);
        // act
        final result = await repository.register(bodyRegister);
        // assert
        verify(() => mockRemoteDatasource.register(bodyRegister));
        expect(result, equals(Left(failure)));
      },
    );

    test(
      'should return internal failure when the call to remote data source is unsuccessful',
      () async {
        final exception = InternalException();
        final failure = InternalFailure(exception.toString());
        // arrange
        when(
          () => mockRemoteDatasource.register(bodyRegister),
        ).thenThrow(exception);
        // act
        final result = await repository.register(bodyRegister);
        // assert
        verify(() => mockRemoteDatasource.register(bodyRegister));
        expect(result, equals(Left(failure)));
      },
    );

    test(
      'should return no internet failure when the call to remote data source is unsuccessful',
      () async {
        final exception = NoInternetException();
        final failure = NoInternetFailure(exception.toString());
        // arrange
        when(
          () => mockRemoteDatasource.register(bodyRegister),
        ).thenThrow(exception);
        // act
        final result = await repository.register(bodyRegister);
        // assert
        verify(() => mockRemoteDatasource.register(bodyRegister));
        expect(result, equals(Left(failure)));
      },
    );

    test(
      'should return internal failure when the call to remote data source is unknown exception',
      () async {
        final exception = Exception('unknown');
        final failure = InternalFailure(exception.toString());
        // arrange
        when(
          () => mockRemoteDatasource.register(bodyRegister),
        ).thenThrow(exception);
        // act
        final result = await repository.register(bodyRegister);
        // assert
        verify(() => mockRemoteDatasource.register(bodyRegister));
        expect(result, equals(Left(failure)));
      },
    );
  });
}
