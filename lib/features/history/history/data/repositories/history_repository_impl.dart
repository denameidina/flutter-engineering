import 'package:morpheme_http/morpheme_http.dart';

import '../../domain/entities/attendance_history_entity.dart';
import '../../mapper.dart';
import '../../domain/repositories/history_repository.dart';
import '../datasources/history_remote_data_source.dart';
import '../models/body/attendance_history_body.dart';

class HistoryRepositoryImpl implements HistoryRepository {
  HistoryRepositoryImpl({required this.remoteDataSource});

  final HistoryRemoteDataSource remoteDataSource;

  @override
  Future<Either<MorphemeFailure, AttendanceHistoryEntity>> attendanceHistory(
    AttendanceHistoryBody body, {
    Map<String, String>? headers,
    CacheStrategy? cacheStrategy,
  }) async {
    try {
      final data = await remoteDataSource.attendanceHistory(
        body,
        headers: headers,
        cacheStrategy: cacheStrategy,
      );
      return Right(data.toEntity());
    } on MorphemeException catch (e) {
      return Left(e.toMorphemeFailure());
    } catch (e) {
      return Left(InternalFailure(e.toString()));
    }
  }
}
