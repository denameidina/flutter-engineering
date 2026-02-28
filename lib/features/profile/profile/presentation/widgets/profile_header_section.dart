import 'package:flutter/material.dart';
import 'package:morpheme_base/morpheme_base.dart';
import 'package:morpheme_flutter_lite/core/components/atoms/atoms.dart';
import 'package:morpheme_flutter_lite/core/themes/morpheme_colors/src/morpheme_color.dart';
import '../cubit/profile_cubit.dart';

class ProfileHeaderSection extends StatelessWidget {
  const ProfileHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    final profile = context.select((ProfileCubit cubit) => cubit.state.profile);

    return Column(
      children: [
        ClipOval(
          child: AtomCachedNetworkImage(
            imageUrl: profile?.data?.avatarUrl ?? '',
            width: 120,
            height: 120,
            fit: BoxFit.cover,
          ),
        ),
        AtomSpacing.vertical16(),
        AtomText.heading2(
          profile?.data?.fullName ?? '-',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        AtomSpacing.vertical4(),
        AtomText.bodyMedium(
          profile?.data?.role ?? '-',
          style: TextStyle(color: context.color.grey),
        ),
      ],
    );
  }
}
