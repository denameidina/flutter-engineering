import 'package:morpheme_http/morpheme_http.dart';

import '../../domain/entities/profile_entity.dart';
import '../../domain/repositories/profile_repository.dart';
import '../models/body/profile_body.dart';

class ProfileMockRepositoryImpl implements ProfileRepository {
  @override
  Future<Either<MorphemeFailure, ProfileEntity>> profile(
    ProfileBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    return Right(ProfileEntity.dummy());
  }
}
