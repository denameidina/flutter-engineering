import 'package:morpheme_base/morpheme_base.dart';
import 'package:morpheme_flutter_lite/core/global_variable.dart';
import 'package:flutter/material.dart';
import 'package:morpheme_flutter_lite/core/components/atoms/atoms.dart';
import 'package:morpheme_flutter_lite/core/extensions/extensions.dart';
import 'package:morpheme_flutter_lite/features/profile/profile/presentation/widgets/profile_setting_section.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:morpheme_flutter_lite/core/constants/constant_sizes.dart';

import '../cubit/profile_cubit.dart';
import '../widgets/profile_header_section.dart';
import '../widgets/profile_info_section.dart';
import '../widgets/profile_logout_section.dart';
import '../widgets/profile_version_section.dart';
import 'package:morpheme_flutter_lite/features/profile/profile/presentation/bloc/profile/profile_bloc.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with MorphemeStatePage<ProfilePage, ProfileCubit> {
  @override
  ProfileCubit setCubit() => locator<ProfileCubit>();

  @override
  Widget buildWidget(BuildContext context) {
    final blocState = context.watch<ProfileBloc>().state;

    return Scaffold(
      appBar: AppBar(title: Text(context.s.profile), centerTitle: true),
      body: Skeletonizer(
        enabled: blocState is ProfileLoading,
        child: AtomRefreshIndicator(
          onRefresh: () async => context.read<ProfileCubit>().fetchProfile(),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(ConstantSizes.defaultPadding),
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                const ProfileHeaderSection(),
                AtomSpacing.vertical32(),
                const ProfileInfoSection(),
                AtomSpacing.vertical32(),
                const ProfileSettingSection(),
                AtomSpacing.vertical32(),
                const ProfileLogoutSection(),
                AtomSpacing.vertical32(),
                const ProfileVersionSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
