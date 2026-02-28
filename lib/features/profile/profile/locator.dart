import 'package:morpheme_flutter_lite/core/global_variable.dart';

import 'data/datasources/profile_remote_data_source.dart';
import 'data/repositories/profile_repository_impl.dart';

import 'domain/repositories/profile_repository.dart';
import 'domain/usecases/profile_use_case.dart';
import 'presentation/bloc/profile/profile_bloc.dart';
import 'presentation/cubit/profile_cubit.dart';

void setupLocatorProfile() {
  // *Cubit
  locator
    ..registerFactory(() => ProfileCubit(profileBloc: locator()))
    // *Bloc
    ..registerFactory(() => ProfileBloc(useCase: locator()))
    // *Usecase
    ..registerLazySingleton(() => ProfileUseCase(repository: locator()))
    // *Repository
    ..registerLazySingleton<ProfileRepository>(
      () => ProfileRepositoryImpl(remoteDataSource: locator()),
    )
    // ..registerLazySingleton<ProfileRepository>(
    //   () => ProfileMockRepositoryImpl(),
    // )
    // *Datasource
    ..registerLazySingleton<ProfileRemoteDataSource>(
      () => ProfileRemoteDataSourceImpl(http: locator()),
    );
}
