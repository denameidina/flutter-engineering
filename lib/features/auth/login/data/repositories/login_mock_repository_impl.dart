import 'package:morpheme_http/morpheme_http.dart';

import '../../domain/entities/login_entity.dart';
import '../../domain/repositories/login_repository.dart';
import '../models/body/login_body.dart';

class LoginMockRepositoryImpl implements LoginRepository {
  @override
  Future<Either<MorphemeFailure, LoginEntity>> login(
    LoginBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    return Right(LoginEntity.dummy());
  }
}
