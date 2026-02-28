// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, unused_local_variable, require_trailing_commas, prefer_single_quotes, prefer_double_quotes, unused_import

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:morpheme_flutter_lite/features/auth/register/data/models/body/list_company_body.dart'
    as body_list_company;

Future<void> main() async {
  initializeDateFormatting();

  test('Test body convert to map', () {
    const bodyListCompany = body_list_company.ListCompanyBody();

    final map = bodyListCompany.toMap();

    expect(map, {});
  });
}
