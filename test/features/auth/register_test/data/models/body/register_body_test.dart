// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:morpheme_flutter_lite/features/auth/register/data/models/body/register_body.dart'
    as body_register;

Future<void> main() async {
  initializeDateFormatting();

  test('Test body convert to map', () {
    const bodyRegister = body_register.RegisterBody(
      companyId: 0,
      division: 'string',
      email: 'string',
      fullName: 'string',
      nip: 'string',
      password: 'string',
    );

    final map = bodyRegister.toMap();

    expect(map, {
      "company_id": 0,
      "division": "string",
      "email": "string",
      "full_name": "string",
      "nip": "string",
      "password": "string",
    });
  });
}
