import 'package:morpheme_http/morpheme_http.dart';

import '../../data/models/body/profile_body.dart';
import '../entities/profile_entity.dart';

abstract class ProfileRepository {
  Future<Either<MorphemeFailure, ProfileEntity>> profile(
    ProfileBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  });
}
