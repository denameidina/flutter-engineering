import 'package:morpheme_base/morpheme_base.dart';

import 'package:morpheme_flutter_lite/core/components/atoms/atoms.dart';
import 'package:morpheme_flutter_lite/core/constants/constant_sizes.dart';
import 'package:morpheme_flutter_lite/core/global_variable.dart';
import 'package:flutter/material.dart';
import 'package:morpheme_flutter_lite/core/themes/morpheme_colors/morpheme_colors.dart';
import 'package:morpheme_flutter_lite/core/extensions/localization_extension.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/presentation/widgets/button_section.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/presentation/widgets/map_section.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/presentation/widgets/radius_section.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/presentation/widgets/selfie_card_section.dart';

import '../cubit/verify_attendance_cubit.dart';

class VerifyAttendancePage extends StatefulWidget {
  const VerifyAttendancePage({super.key});

  @override
  State<VerifyAttendancePage> createState() => _VerifyAttendancePageState();
}

class _VerifyAttendancePageState extends State<VerifyAttendancePage>
    with MorphemeStatePage<VerifyAttendancePage, VerifyAttendanceCubit> {
  @override
  VerifyAttendanceCubit setCubit() => locator<VerifyAttendanceCubit>();

  @override
  Widget buildWidget(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverAppBar(
                  expandedHeight: 350.0,
                  pinned: true,
                  backgroundColor: context.color.background,
                  title: Text(context.s.verifyAttendance),
                  flexibleSpace: FlexibleSpaceBar(
                    collapseMode: CollapseMode.parallax,
                    background: MapSection(),
                  ),
                ),
                SliverToBoxAdapter(child: AtomSpacing.vertical16()),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: ConstantSizes.s16,
                    ),
                    child: Column(
                      spacing: ConstantSizes.s24,
                      children: [
                        const RadiusSection(),
                        const SelfieCardSection(),
                        AtomText.bodySmall(
                          context.s.locationAndPhotoSaved,
                          textAlign: TextAlign.center,
                          color: context.color.grey,
                        ),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: AtomSpacing.vertical16()),
              ],
            ),
          ),

          ButtonSection(),
        ],
      ),
    );
  }
}
