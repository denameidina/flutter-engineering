import 'package:morpheme_flutter_lite/core/global_variable.dart';

import 'domain/usecases/attendance_today_use_case.dart';
import 'presentation/bloc/attendance_today/attendance_today_bloc.dart';
import 'data/datasources/home_remote_data_source.dart';
import 'data/repositories/home_repository_impl.dart';

import 'domain/repositories/home_repository.dart';
import 'domain/usecases/profile_use_case.dart';
import 'presentation/bloc/profile/profile_bloc.dart';
import 'presentation/cubit/home_cubit.dart';

void setupLocatorHome() {
  // *Cubit
  locator
    ..registerFactory(
      () => HomeCubit(attendanceTodayBloc: locator(), profileBloc: locator()),
    )
    // *Bloc
    ..registerFactory(() => ProfileBloc(useCase: locator()))
    // *Usecase
    ..registerLazySingleton(() => ProfileUseCase(repository: locator()))
    // *Repository
    ..registerLazySingleton<HomeRepository>(
      () => HomeRepositoryImpl(remoteDataSource: locator()),
    )
    // ..registerLazySingleton<HomeRepository>(
    //   () => HomeMockRepositoryImpl(),
    // )
    // *Datasource
    ..registerLazySingleton<HomeRemoteDataSource>(
      () => HomeRemoteDataSourceImpl(http: locator()),
    )
    // *Bloc
    ..registerFactory(() => AttendanceTodayBloc(useCase: locator()))
    // *Usecase
    ..registerLazySingleton(
      () => AttendanceTodayUseCase(repository: locator()),
    );
}
