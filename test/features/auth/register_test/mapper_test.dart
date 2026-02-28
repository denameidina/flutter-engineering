// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:morpheme_flutter_lite/features/auth/register/mapper.dart';
import 'package:morpheme_flutter_lite/features/auth/register/data/models/response/list_company_response.dart'
    as response_list_company;
import 'package:morpheme_flutter_lite/features/auth/register/domain/entities/list_company_entity.dart'
    as entity_list_company;
import 'package:morpheme_flutter_lite/features/auth/register/data/models/response/register_response.dart'
    as response_register;
import 'package:morpheme_flutter_lite/features/auth/register/domain/entities/register_entity.dart'
    as entity_register;
import 'package:flutter_test/flutter_test.dart';

Future<void> main() async {
  test('mapper response model to entity ListCompany', () {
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
    const entityListCompany = entity_list_company.ListCompanyEntity(
      data: [
        entity_list_company.DataListCompany(
          createdAt: 'string',
          id: 0,
          latitude: 0.0,
          longitude: 0.0,
          maxRadius: 0,
          name: 'string',
          updatedAt: 'string',
        ),
      ],
      meta: entity_list_company.MetaListCompany(
        code: 0,
        message: 'string',
        status: 'string',
      ),
    );

    expect(responseListCompany.toEntity(), entityListCompany);
  });

  test('mapper entity to response model ListCompany', () {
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
    const entityListCompany = entity_list_company.ListCompanyEntity(
      data: [
        entity_list_company.DataListCompany(
          createdAt: 'string',
          id: 0,
          latitude: 0.0,
          longitude: 0.0,
          maxRadius: 0,
          name: 'string',
          updatedAt: 'string',
        ),
      ],
      meta: entity_list_company.MetaListCompany(
        code: 0,
        message: 'string',
        status: 'string',
      ),
    );

    expect(entityListCompany.toResponse(), responseListCompany);
  });

  test('mapper response model to entity Register', () {
    const responseRegister = response_register.RegisterResponse(
      data: response_register.DataRegister(
        user: response_register.UserRegister(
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
      meta: response_register.MetaRegister(
        code: 0,
        message: 'string',
        status: 'string',
      ),
    );
    const entityRegister = entity_register.RegisterEntity(
      data: entity_register.DataRegister(
        user: entity_register.UserRegister(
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
      meta: entity_register.MetaRegister(
        code: 0,
        message: 'string',
        status: 'string',
      ),
    );

    expect(responseRegister.toEntity(), entityRegister);
  });

  test('mapper entity to response model Register', () {
    const responseRegister = response_register.RegisterResponse(
      data: response_register.DataRegister(
        user: response_register.UserRegister(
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
      meta: response_register.MetaRegister(
        code: 0,
        message: 'string',
        status: 'string',
      ),
    );
    const entityRegister = entity_register.RegisterEntity(
      data: entity_register.DataRegister(
        user: entity_register.UserRegister(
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
      meta: entity_register.MetaRegister(
        code: 0,
        message: 'string',
        status: 'string',
      ),
    );

    expect(entityRegister.toResponse(), responseRegister);
  });
}
