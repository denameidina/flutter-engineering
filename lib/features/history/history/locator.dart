import 'package:morpheme_flutter_lite/core/global_variable.dart';

import 'data/datasources/history_remote_data_source.dart';
import 'data/repositories/history_repository_impl.dart';

import 'domain/repositories/history_repository.dart';
import 'domain/usecases/attendance_history_use_case.dart';
import 'presentation/bloc/attendance_history/attendance_history_bloc.dart';
import 'presentation/cubit/history_cubit.dart';

void setupLocatorHistory() {
  // *Cubit
  locator
    ..registerFactory(() => HistoryCubit(attendanceHistoryBloc: locator()))
    // *Bloc
    ..registerFactory(() => AttendanceHistoryBloc(useCase: locator()))
    // *Usecase
    ..registerLazySingleton(
      () => AttendanceHistoryUseCase(repository: locator()),
    )
    // *Repository
    ..registerLazySingleton<HistoryRepository>(
      () => HistoryRepositoryImpl(remoteDataSource: locator()),
    )
    // ..registerLazySingleton<HistoryRepository>(
    //   () => HistoryMockRepositoryImpl(),
    // )
    // *Datasource
    ..registerLazySingleton<HistoryRemoteDataSource>(
      () => HistoryRemoteDataSourceImpl(http: locator()),
    );
}
