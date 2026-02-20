import 'package:morpheme_http/morpheme_http.dart';

import '../../data/models/body/detail_company_body.dart';
import '../entities/detail_company_entity.dart';
import '../repositories/verify_attendance_repository.dart';

class DetailCompanyUseCase
    implements UseCase<DetailCompanyEntity, DetailCompanyBody> {
  DetailCompanyUseCase({required this.repository});

  final VerifyAttendanceRepository repository;

  @override
  Future<Either<MorphemeFailure, DetailCompanyEntity>> call(
    DetailCompanyBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  }) {
    return repository.detailCompany(
      body,
      headers: headers,
      cacheStrategy: cacheStrategy,
    );
  }
}
