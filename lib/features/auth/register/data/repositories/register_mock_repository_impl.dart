import 'package:morpheme_http/morpheme_http.dart';

import '../../domain/entities/register_entity.dart';
import '../models/body/register_body.dart';
import '../../domain/entities/list_company_entity.dart';
import '../../domain/repositories/register_repository.dart';
import '../models/body/list_company_body.dart';

class RegisterMockRepositoryImpl implements RegisterRepository {
  @override
  Future<Either<MorphemeFailure, ListCompanyEntity>> listCompany(
    ListCompanyBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    return Right(ListCompanyEntity.dummy());
  }

  @override
  Future<Either<MorphemeFailure, RegisterEntity>> register(
    RegisterBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    return Right(RegisterEntity.dummy());
  }
}
