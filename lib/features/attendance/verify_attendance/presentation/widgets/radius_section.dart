import 'package:flutter/material.dart';
import 'package:morpheme_base/morpheme_base.dart';
import 'package:morpheme_flutter_lite/core/components/components.dart';
import 'package:morpheme_flutter_lite/core/constants/constant_radius.dart';
import 'package:morpheme_flutter_lite/core/constants/constant_sizes.dart';
import 'package:morpheme_flutter_lite/core/themes/morpheme_colors/src/morpheme_color.dart';
import 'package:morpheme_flutter_lite/core/extensions/localization_extension.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/presentation/bloc/detail_company/detail_company_bloc.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/presentation/cubit/verify_attendance_cubit.dart';
import 'package:skeletonizer/skeletonizer.dart';

class RadiusSection extends StatelessWidget {
  const RadiusSection({super.key});

  @override
  Widget build(BuildContext context) {
    final companyState = context.watch<DetailCompanyBloc>().state;

    final detailCompany = context.select(
      (VerifyAttendanceCubit cubit) => cubit.state.detailCompany,
    );
    final radiusInMeter = context.select(
      (VerifyAttendanceCubit cubit) => cubit.state.radiusInMeter,
    );

    final radiusPercentage =
        (radiusInMeter ?? 0) / (detailCompany?.maxRadius ?? 1);

    return Skeletonizer(
      enabled: companyState.isLoading,
      child: Container(
        padding: const EdgeInsets.all(ConstantSizes.s16),
        decoration: BoxDecoration(
          color: context.color.fillTextField,
          borderRadius: BorderRadius.circular(ConstantRadius.r12),
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: .start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.circle,
                            color: context.color.primary,
                            size: ConstantSizes.s8,
                          ),
                          AtomSpacing.horizontal8(),
                          AtomText.bodySmallBold(
                            context.s.withinRadius,
                            color: context.color.primary,
                          ),
                        ],
                      ),
                      AtomSpacing.vertical8(),
                      AtomText.bodyLargeSemiBold('$radiusInMeter meter'),
                      AtomSpacing.vertical4(),
                      AtomText.bodySmall(
                        context.s.distanceFromOffice,
                        color: context.color.grey,
                      ),
                    ],
                  ),
                ),
                Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: context.color.primary.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: Icon(Icons.refresh, color: context.color.primary),
                        onPressed: () => context
                            .read<VerifyAttendanceCubit>()
                            .getCurrentPosition(),
                      ),
                    ),
                    AtomSpacing.vertical4(),
                    AtomText.bodySmall(context.s.refresh),
                  ],
                ),
              ],
            ),
            AtomSpacing.vertical16(),
            Row(
              children: [
                Icon(Icons.satellite_alt, color: context.color.primary),
                AtomSpacing.horizontal16(),
                Expanded(
                  child: LinearProgressIndicator(
                    value: radiusPercentage,
                    minHeight: ConstantSizes.s8,
                    color: context.color.primary,
                    backgroundColor: context.color.border,
                    borderRadius: BorderRadius.circular(ConstantRadius.full),
                  ),
                ),
                AtomSpacing.horizontal16(),
                AtomText.bodySmall(
                  context.s.accurateGps,
                  color: context.color.primary,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
