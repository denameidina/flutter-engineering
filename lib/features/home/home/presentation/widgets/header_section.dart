import 'package:flutter/material.dart';
import 'package:morpheme_base/morpheme_base.dart';
import 'package:morpheme_cached_network_image/morpheme_cached_network_image.dart';
import 'package:morpheme_flutter_lite/core/components/components.dart';
import 'package:morpheme_flutter_lite/core/constants/constant_sizes.dart';
import 'package:morpheme_flutter_lite/core/extensions/localization_extension.dart';
import 'package:morpheme_flutter_lite/core/extensions/string_extensions.dart';
import 'package:morpheme_flutter_lite/core/global_cubit/global_cubit.dart';
import 'package:morpheme_flutter_lite/core/themes/morpheme_colors/morpheme_colors.dart';
import 'package:morpheme_flutter_lite/features/home/home/presentation/bloc/profile/profile_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    final profileState = context.watch<ProfileBloc>().state;

    final profile = context.select((GlobalCubit bloc) => bloc.state.profile);

    return Skeletonizer(
      enabled: profileState.isLoading,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              spacing: ConstantSizes.s2,
              children: [
                AtomText.bodyMedium(
                  context.s.selamatDatang,
                  color: context.color.grey,
                ),
                AtomText.heading2(profile?.data?.fullName ?? ''),
                AtomBadge.primary(text: profile?.data?.division ?? ''),
              ],
            ),
          ),
          SizedBox(
            width: ConstantSizes.s48,
            height: ConstantSizes.s48,
            child: Stack(
              children: [
                ClipOval(
                  child: MorphemeCachedNetworkImage(
                    imageUrl: profile?.data?.avatarUrl ?? '',
                    width: double.infinity,
                    height: double.infinity,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        alignment: .center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: context.color.primary,
                        ),
                        child: AtomText.bodyMedium(
                          profile?.data?.fullName?.getInitials() ?? '',
                          color: context.color.background,
                        ),
                      );
                    },
                  ),
                ),
                Positioned(
                  right: ConstantSizes.s2,
                  bottom: ConstantSizes.s2,
                  child: Container(
                    width: ConstantSizes.s8,
                    height: ConstantSizes.s8,
                    decoration: BoxDecoration(
                      color: context.color.primary,
                      shape: BoxShape.circle,
                      border: Border.all(color: context.color.background),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
