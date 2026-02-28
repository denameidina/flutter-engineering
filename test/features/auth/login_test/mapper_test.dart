// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:morpheme_flutter_lite/features/auth/login/mapper.dart';
import 'package:morpheme_flutter_lite/features/auth/login/data/models/response/login_response.dart'
    as response_login;
import 'package:morpheme_flutter_lite/features/auth/login/domain/entities/login_entity.dart'
    as entity_login;
import 'package:flutter_test/flutter_test.dart';

Future<void> main() async {
  test('mapper response model to entity Login', () {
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
    const entityLogin = entity_login.LoginEntity(
      data: entity_login.DataLogin(
        user: entity_login.UserLogin(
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
      meta: entity_login.MetaLogin(
        code: 0,
        message: 'string',
        status: 'string',
      ),
    );

    expect(responseLogin.toEntity(), entityLogin);
  });

  test('mapper entity to response model Login', () {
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
    const entityLogin = entity_login.LoginEntity(
      data: entity_login.DataLogin(
        user: entity_login.UserLogin(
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
      meta: entity_login.MetaLogin(
        code: 0,
        message: 'string',
        status: 'string',
      ),
    );

    expect(entityLogin.toResponse(), responseLogin);
  });
}
