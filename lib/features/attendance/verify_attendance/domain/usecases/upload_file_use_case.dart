import 'package:morpheme_http/morpheme_http.dart';

import '../../data/models/body/upload_file_body.dart';
import '../entities/upload_file_entity.dart';
import '../repositories/verify_attendance_repository.dart';

class UploadFileUseCase implements UseCase<UploadFileEntity, UploadFileBody> {
  UploadFileUseCase({required this.repository});

  final VerifyAttendanceRepository repository;

  @override
  Future<Either<MorphemeFailure, UploadFileEntity>> call(
    UploadFileBody body, {
    Map<String, String>? headers,
  }) {
    return repository.uploadFile(body, headers: headers);
  }
}
