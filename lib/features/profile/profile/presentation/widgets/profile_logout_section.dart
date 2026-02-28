import 'package:flutter/material.dart';
import 'package:morpheme_base/morpheme_base.dart';
import 'package:morpheme_flutter_lite/core/components/atoms/atoms.dart';
import 'package:morpheme_flutter_lite/core/themes/morpheme_colors/src/morpheme_color.dart';
import 'package:morpheme_flutter_lite/core/extensions/localization_extension.dart';
import '../cubit/profile_cubit.dart';

class ProfileLogoutSection extends StatelessWidget {
  const ProfileLogoutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: AtomButton.elevated(
        style: ElevatedButton.styleFrom(
          backgroundColor: context.color.bgError,
          foregroundColor: context.color.error,
          elevation: 0,
        ),
        text: context.s.logout,
        onPressed: () => context.read<ProfileCubit>().onLogoutPressed(context),
      ),
    );
  }
}
