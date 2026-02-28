import 'package:morpheme_flutter_lite/core/constants/constant_routes.dart';
import 'package:go_router/go_router.dart';
import 'package:morpheme_flutter_lite/core/global_cubit/global_cubit.dart';
import 'package:morpheme_flutter_lite/core/themes/morpheme_themes/morpheme_themes.dart';
import 'package:morpheme_flutter_lite/core/utils/flutter_secure_storage_helper.dart';
import 'package:morpheme_flutter_lite/features/profile/profile/domain/entities/profile_entity.dart';
import 'package:morpheme_flutter_lite/features/profile/profile/data/models/body/profile_body.dart';
import 'package:morpheme_flutter_lite/features/profile/profile/presentation/bloc/profile/profile_bloc.dart';
import 'package:morpheme_base/morpheme_base.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:morpheme_flutter_lite/core/extensions/extensions.dart';

import '../pages/profile_page.dart';

part 'profile_state.dart';

class ProfileCubit extends MorphemeCubit<ProfileStateCubit> {
  ProfileCubit({required this.profileBloc}) : super(const ProfileStateCubit());

  final ProfileBloc profileBloc;

  @override
  void initState(BuildContext context) {
    super.initState(context);
    fetchProfile();
  }

  @override
  void initArgument<T>(BuildContext context, T widget) {
    super.initArgument(context, widget);
    if (widget is! ProfilePage) return;
  }

  @override
  List<BlocProvider> blocProviders(BuildContext context) => [
    BlocProvider<ProfileBloc>.value(value: profileBloc),
  ];
  @override
  List<BlocListener> blocListeners(BuildContext context) => [
    BlocListener<ProfileBloc, ProfileState>(listener: listenerProfileBloc),
  ];
  @override
  void dispose() {
    profileBloc.close();
    super.dispose();
  }

  void onLogoutPressed(BuildContext context) async {
    await FlutterSecureStorageHelper.removeToken();
    if (context.mounted) {
      context.goNamed(ConstantRoutes.login);
    }
  }

  void onLanguageChanged(BuildContext context, Locale? value) {
    if (value != null) {
      context.read<GlobalCubit>().changeLocale(value);
    }
  }

  void onThemeChanged(BuildContext context, MorphemeTheme? value) {
    if (value != null) {
      context.read<GlobalCubit>().changeTheme(value);
    }
  }

  void fetchProfile() {
    profileBloc.add(FetchProfile(const ProfileBody()));
  }

  void listenerProfileBloc(BuildContext context, ProfileState state) {
    state.when(
      onFailed: (state) {
        state.failure.showSnackbar(context);
      },
      onSuccess: (state) {
        emit(this.state.copyWith(profile: state.data));
      },
    );
  }
}
