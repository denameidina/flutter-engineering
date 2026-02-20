import 'dart:io';

import 'package:go_router/go_router.dart';
import 'package:morpheme_extension/morpheme_extension.dart';
import 'package:morpheme_flutter_lite/core/components/components.dart';
import 'package:morpheme_flutter_lite/core/extensions/build_context_extension.dart';
import 'package:morpheme_flutter_lite/core/extensions/morpheme_failure_extension.dart';
import 'package:morpheme_flutter_lite/core/global_cubit/global_cubit.dart';
import 'package:morpheme_flutter_lite/core/utils/image_picker_util.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/body/attendance_check_in_body.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/body/attendance_check_out_body.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/body/attendance_today_body.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/body/detail_company_body.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/data/models/body/upload_file_body.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/entities/attendance_today_entity.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/domain/entities/detail_company_entity.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/presentation/bloc/attendance_check_out/attendance_check_out_bloc.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/presentation/bloc/attendance_check_in/attendance_check_in_bloc.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/presentation/bloc/upload_file/upload_file_bloc.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/presentation/bloc/attendance_today/attendance_today_bloc.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/presentation/bloc/detail_company/detail_company_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:morpheme_base/morpheme_base.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:morpheme_flutter_lite/core/utils/geolocator_util.dart';
import 'package:url_launcher/url_launcher.dart';

part 'verify_attendance_state.dart';

class VerifyAttendanceCubit extends MorphemeCubit<VerifyAttendanceStateCubit> {
  VerifyAttendanceCubit({
    required this.detailCompanyBloc,
    required this.attendanceTodayBloc,
    required this.uploadFileBloc,
    required this.attendanceCheckInBloc,
    required this.attendanceCheckOutBloc,
  }) : super(VerifyAttendanceStateCubit());

  final DetailCompanyBloc detailCompanyBloc;
  final AttendanceTodayBloc attendanceTodayBloc;
  final UploadFileBloc uploadFileBloc;
  final AttendanceCheckInBloc attendanceCheckInBloc;
  final AttendanceCheckOutBloc attendanceCheckOutBloc;

  final mapController = MapController();

  @override
  void initState(BuildContext context) {
    super.initState(context);

    onRefresh(context);
  }

  @override
  List<BlocProvider> blocProviders(BuildContext context) => [
    BlocProvider<AttendanceCheckOutBloc>.value(value: attendanceCheckOutBloc),
    BlocProvider<AttendanceCheckInBloc>.value(value: attendanceCheckInBloc),
    BlocProvider<UploadFileBloc>.value(value: uploadFileBloc),
    BlocProvider<AttendanceTodayBloc>.value(value: attendanceTodayBloc),
    BlocProvider<DetailCompanyBloc>.value(value: detailCompanyBloc),
  ];

  @override
  List<BlocListener> blocListeners(BuildContext context) => [
    BlocListener<AttendanceCheckOutBloc, AttendanceCheckOutState>(
      listener: listenerAttendanceCheckOutBloc,
    ),
    BlocListener<AttendanceCheckInBloc, AttendanceCheckInState>(
      listener: listenerAttendanceCheckInBloc,
    ),
    BlocListener<UploadFileBloc, UploadFileState>(
      listener: listenerUploadFileBloc,
    ),
    BlocListener<AttendanceTodayBloc, AttendanceTodayState>(
      listener: listenerAttendanceTodayBloc,
    ),
    BlocListener<DetailCompanyBloc, DetailCompanyState>(
      listener: listenerDetailCompanyBloc,
    ),
  ];

  @override
  void dispose() {
    detailCompanyBloc.close();
    attendanceTodayBloc.close();
    uploadFileBloc.close();
    attendanceCheckInBloc.close();
    attendanceCheckOutBloc.close();
    super.dispose();
  }

  void onRefresh(BuildContext context) {
    getCurrentPosition();
    fetchAttendanceToday();
    fetchDetailCompany(context);
  }

  void getCurrentPosition() async {
    final position = await GeolocatorUtil.getCurrentPosition();
    emit(state.copyWith(position: position));
    mapController.move(
      LatLng(
        position?.latitude ?? -6.17507499450385,
        position?.longitude ?? 106.82703458890673,
      ),
      15,
    );

    calculateRadiusInMeter();
  }

  void calculateRadiusInMeter() {
    if (state.position == null || state.detailCompany == null) return;

    final radiusInMeter = GeolocatorUtil.calculateRadiusInMeter(
      state.detailCompany?.latitude ?? 0,
      state.detailCompany?.longitude ?? 0,
      state.position?.latitude ?? 0,
      state.position?.longitude ?? 0,
    );

    emit(state.copyWith(radiusInMeter: radiusInMeter));
    validateAttendance();
  }

  void onMapContributorPressed(BuildContext context) {
    try {
      launchUrl(Uri.parse('https://openstreetmap.org/copyright'));
    } catch (_) {}
  }

  void onTakeSelfiePressed(BuildContext context) async {
    final image = await ImagePickerUtil.pickImageFromCamera();

    if (image != null) fetchUploadFile(image);
  }

  void validateAttendance() {
    final isValidateAttendance =
        state.selfieUrl.isNotNullOrEmpty &&
        (state.radiusInMeter ?? 100) < (state.detailCompany?.maxRadius ?? 50);
    emit(state.copyWith(isValidateAttendance: isValidateAttendance));
  }

  void onCheckInOrCheckOutPressed(BuildContext context) {
    if (state.attendanceToday?.isCheckIn ?? false) {
      fetchAttendanceCheckOut();
    } else {
      fetchAttendanceCheckIn();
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

  void fetchDetailCompany(BuildContext context) {
    final profile = context.read<GlobalCubit>().state.profile;

    detailCompanyBloc.add(
      FetchDetailCompany(
        DetailCompanyBody(id: profile?.data?.companyId?.toString() ?? '1'),
      ),
    );
  }

  void listenerDetailCompanyBloc(
    BuildContext context,
    DetailCompanyState state,
  ) {
    state.when(
      onFailed: (state) => state.failure.showSnackbar(context),
      onSuccess: (state) {
        final data = state.data.data;

        emit(this.state.copyWith(detailCompany: data));
        calculateRadiusInMeter();
      },
    );
  }

  void fetchUploadFile(File file) {
    uploadFileBloc.add(
      FetchUploadFile(
        UploadFileBody(
          files: {
            'image': [file],
          },
          type: 'attendance',
        ),
      ),
    );
  }

  void listenerUploadFileBloc(BuildContext context, UploadFileState state) {
    state.when(
      onFailed: (state) => state.failure.showSnackbar(context),
      onSuccess: (state) {
        final data = state.data.data?.url;

        emit(this.state.copyWith(selfieUrl: data));
        validateAttendance();
      },
    );
  }

  void fetchAttendanceCheckIn() {
    attendanceCheckInBloc.add(
      FetchAttendanceCheckIn(
        AttendanceCheckInBody(
          latitude: state.position?.latitude ?? 0,
          longitude: state.position?.longitude ?? 0,
          photo: state.selfieUrl,
        ),
      ),
    );
  }

  void listenerAttendanceCheckInBloc(
    BuildContext context,
    AttendanceCheckInState state,
  ) {
    state.when(
      onFailed: (state) => state.failure.showSnackbar(context),
      onSuccess: (state) {
        context
          ..pop(true)
          ..showSnackBar(
            MorphemeSnackBar.success(
              context: context,
              message: state.data.meta?.message ?? 'Check in berhasil',
            ),
          );
      },
    );
  }

  void fetchAttendanceCheckOut() {
    attendanceCheckOutBloc.add(
      FetchAttendanceCheckOut(
        AttendanceCheckOutBody(
          latitude: state.position?.latitude ?? 0,
          longitude: state.position?.longitude ?? 0,
          photo: state.selfieUrl,
        ),
      ),
    );
  }

  void listenerAttendanceCheckOutBloc(
    BuildContext context,
    AttendanceCheckOutState state,
  ) {
    state.when(
      onFailed: (state) => state.failure.showSnackbar(context),
      onSuccess: (state) {
        context
          ..pop(true)
          ..showSnackBar(
            MorphemeSnackBar.success(
              context: context,
              message: state.data.meta?.message ?? 'Check out berhasil',
            ),
          );
      },
    );
  }
}
