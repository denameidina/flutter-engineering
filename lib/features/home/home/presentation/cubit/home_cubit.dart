import 'package:morpheme_flutter_lite/core/extras/profile/profile_extra.dart';
import 'package:morpheme_flutter_lite/core/global_cubit/global_cubit.dart';
import 'package:morpheme_flutter_lite/core/utils/flutter_secure_storage_helper.dart';
import 'package:morpheme_flutter_lite/features/home/home/data/models/body/profile_body.dart';
import 'package:morpheme_flutter_lite/features/home/home/mapper.dart';
import 'package:morpheme_flutter_lite/features/home/home/presentation/bloc/profile/profile_bloc.dart';
import 'package:morpheme_flutter_lite/core/extensions/morpheme_failure_extension.dart';
import 'package:morpheme_flutter_lite/features/home/home/data/models/body/attendance_today_body.dart';
import 'package:morpheme_flutter_lite/features/home/home/domain/entities/attendance_today_entity.dart';
import 'package:morpheme_flutter_lite/features/home/home/presentation/bloc/attendance_today/attendance_today_bloc.dart';
import 'dart:async';

import 'package:go_router/go_router.dart';
import 'package:morpheme_base/morpheme_base.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:morpheme_flutter_lite/core/constants/constant_routes.dart';
import 'package:morpheme_flutter_lite/core/utils/geocoding_util.dart';
import 'package:morpheme_flutter_lite/core/utils/geolocator_util.dart';

part 'home_state.dart';

class HomeCubit extends MorphemeCubit<HomeStateCubit> {
  HomeCubit({required this.profileBloc, required this.attendanceTodayBloc})
    : super(HomeStateCubit());

  final ProfileBloc profileBloc;
  final AttendanceTodayBloc attendanceTodayBloc;

  Timer? timer;

  @override
  void initState(BuildContext context) {
    super.initState(context);
    emit(state.copyWith(dateTime: DateTime.now()));
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      emit(state.copyWith(dateTime: DateTime.now()));
    });

    onRefresh();
  }

  @override
  List<BlocProvider> blocProviders(BuildContext context) => [
    BlocProvider<AttendanceTodayBloc>.value(value: attendanceTodayBloc),
    BlocProvider<ProfileBloc>.value(value: profileBloc),
  ];
  @override
  List<BlocListener> blocListeners(BuildContext context) => [
    BlocListener<AttendanceTodayBloc, AttendanceTodayState>(
      listener: listenerAttendanceTodayBloc,
    ),
    BlocListener<ProfileBloc, ProfileState>(listener: listenerProfileBloc),
  ];
  @override
  void dispose() {
    profileBloc.close();
    attendanceTodayBloc.close();
    super.dispose();
    timer?.cancel();
  }

  void onRefresh() {
    FlutterSecureStorageHelper.removeToken();

    getCurrentLocation();
    fetchProfile();
    fetchAttendanceToday();
  }

  void getCurrentLocation() async {
    final position = await GeolocatorUtil.getCurrentPosition();
    final address = await GeocodingUtil.getAddressFromLatLong(
      position?.latitude ?? 0,
      position?.longitude ?? 0,
    );
    emit(state.copyWith(address: address));
  }

  void onAttendancePressed(BuildContext context) async {
    final result = await context.pushNamed(ConstantRoutes.verifyAttendance);
    if (result is bool && result) {
      fetchAttendanceToday();
    }
  }

  void fetchAttendanceToday() {
    attendanceTodayBloc.add(FetchAttendanceToday(AttendanceTodayBody()));
  }

  void listenerAttendanceTodayBloc(
    BuildContext context,
    AttendanceTodayState state,
  ) {
    state.when(
      onFailed: (state) => state.failure.showSnackbar(context),
      onSuccess: (state) {
        final data = state.data.data;

        emit(this.state.copyWith(attendanceToday: data));
      },
    );
  }

  void fetchProfile() {
    profileBloc.add(FetchProfile(ProfileBody()));
  }

  void listenerProfileBloc(BuildContext context, ProfileState state) {
    state.when(
      onFailed: (state) => state.failure.showSnackbar(context),
      onSuccess: (state) {
        final data = state.data;

        final profile = ProfileExtra.fromMap(data.toResponse().toMap());
        context.read<GlobalCubit>().changeProfile(profile);
      },
    );
  }
}
