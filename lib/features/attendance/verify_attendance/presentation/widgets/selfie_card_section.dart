import 'package:flutter/material.dart';
import 'package:morpheme_base/morpheme_base.dart';
import 'package:morpheme_cached_network_image/morpheme_cached_network_image.dart';
import 'package:morpheme_extension/morpheme_extension.dart';
import 'package:morpheme_flutter_lite/core/assets/assets.dart';
import 'package:morpheme_flutter_lite/core/components/atoms/atoms.dart';
import 'package:morpheme_flutter_lite/core/constants/constant_sizes.dart';
import 'package:morpheme_flutter_lite/core/themes/morpheme_colors/src/morpheme_color.dart';
import 'package:morpheme_flutter_lite/core/extensions/localization_extension.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/presentation/bloc/upload_file/upload_file_bloc.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/presentation/cubit/verify_attendance_cubit.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SelfieCardSection extends StatelessWidget {
  const SelfieCardSection({super.key});

  @override
  Widget build(BuildContext context) {
    final uploadFileState = context.watch<UploadFileBloc>().state;

    final selfieUrl = context.select(
      (VerifyAttendanceCubit bloc) => bloc.state.selfieUrl,
    );

    return Skeletonizer(
      enabled: uploadFileState.isLoading,
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.face, color: context.color.white),
              AtomSpacing.horizontal16(),
              Expanded(
                child: AtomText.bodyLargeSemiBold(context.s.selfieProof),
              ),
              AtomBadge.grey(text: context.s.mandatory),
            ],
          ),
          AtomSpacing.vertical16(),

          GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () => context
                .read<VerifyAttendanceCubit>()
                .onTakeSelfiePressed(context),
            child: Container(
              height: 180,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                image: DecorationImage(
                  image: selfieUrl.isNotNullOrEmpty
                      ? MorphemeCachedNetworkImageProvider(selfieUrl ?? '')
                      : AssetImage(
                          Theme.of(context).brightness == Brightness.dark
                              ? MorphemeImages.placeholderSelfie
                              : MorphemeImages.placeholderSelfieLight,
                        ),
                  fit: selfieUrl.isNotNullOrEmpty
                      ? BoxFit.contain
                      : BoxFit.cover,
                ),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: .center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(ConstantSizes.s16),
                      decoration: BoxDecoration(
                        color: context.color.bgGrey,
                        shape: BoxShape.circle,
                        border: Border.all(color: context.color.white),
                      ),
                      child: Icon(Icons.camera_alt, color: context.color.white),
                    ),
                    AtomSpacing.vertical16(),
                    AtomText.bodyMediumBold(
                      context.s.tapToTakePhoto,
                      color: context.color.white,
                    ),
                    AtomSpacing.vertical4(),
                    AtomText.bodySmall(
                      context.s.ensureFaceVisible,
                      color: context.color.grey,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
