import 'package:morpheme_flutter_lite/core/global_variable.dart';

import 'domain/usecases/attendance_check_out_use_case.dart';
import 'presentation/bloc/attendance_check_out/attendance_check_out_bloc.dart';
import 'domain/usecases/attendance_check_in_use_case.dart';
import 'presentation/bloc/attendance_check_in/attendance_check_in_bloc.dart';
import 'domain/usecases/upload_file_use_case.dart';
import 'presentation/bloc/upload_file/upload_file_bloc.dart';
import 'domain/usecases/attendance_today_use_case.dart';
import 'presentation/bloc/attendance_today/attendance_today_bloc.dart';
import 'data/datasources/verify_attendance_remote_data_source.dart';
import 'data/repositories/verify_attendance_repository_impl.dart';

import 'domain/repositories/verify_attendance_repository.dart';
import 'domain/usecases/detail_company_use_case.dart';
import 'presentation/bloc/detail_company/detail_company_bloc.dart';
import 'presentation/cubit/verify_attendance_cubit.dart';

void setupLocatorVerifyAttendance() {
  // *Cubit
  locator
    ..registerFactory(
      () => VerifyAttendanceCubit(
        attendanceCheckInBloc: locator(),
        attendanceCheckOutBloc: locator(),
        detailCompanyBloc: locator(),
        attendanceTodayBloc: locator(),
        uploadFileBloc: locator(),
      ),
    )
    // *Bloc
    ..registerFactory(() => DetailCompanyBloc(useCase: locator()))
    // *Usecase
    ..registerLazySingleton(() => DetailCompanyUseCase(repository: locator()))
    // *Repository
    ..registerLazySingleton<VerifyAttendanceRepository>(
      () => VerifyAttendanceRepositoryImpl(remoteDataSource: locator()),
    )
    // ..registerLazySingleton<VerifyAttendanceRepository>(
    //   () => VerifyAttendanceMockRepositoryImpl(),
    // )
    // *Datasource
    ..registerLazySingleton<VerifyAttendanceRemoteDataSource>(
      () => VerifyAttendanceRemoteDataSourceImpl(http: locator()),
    )
    // *Bloc
    ..registerFactory(() => AttendanceTodayBloc(useCase: locator()))
    // *Usecase
    ..registerLazySingleton(() => AttendanceTodayUseCase(repository: locator()))
    // *Bloc
    ..registerFactory(() => UploadFileBloc(useCase: locator()))
    // *Usecase
    ..registerLazySingleton(() => UploadFileUseCase(repository: locator()))
    // *Bloc
    ..registerFactory(() => AttendanceCheckInBloc(useCase: locator()))
    // *Usecase
    ..registerLazySingleton(
      () => AttendanceCheckInUseCase(repository: locator()),
    )
    // *Bloc
    ..registerFactory(() => AttendanceCheckOutBloc(useCase: locator()))
    // *Usecase
    ..registerLazySingleton(
      () => AttendanceCheckOutUseCase(repository: locator()),
    );
}
