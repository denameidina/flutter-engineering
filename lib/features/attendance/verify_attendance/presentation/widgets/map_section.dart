import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:morpheme_base/morpheme_base.dart';
import 'package:morpheme_flutter_lite/core/constants/constant_sizes.dart';
import 'package:morpheme_flutter_lite/core/environment.dart';
import 'package:morpheme_flutter_lite/core/themes/morpheme_colors/morpheme_colors.dart';
import 'package:morpheme_flutter_lite/features/attendance/verify_attendance/presentation/cubit/verify_attendance_cubit.dart';

class MapSection extends StatelessWidget {
  const MapSection({super.key});

  @override
  Widget build(BuildContext context) {
    final mapController = context.select(
      (VerifyAttendanceCubit bloc) => bloc.mapController,
    );

    final position = context.select(
      (VerifyAttendanceCubit bloc) => bloc.state.position,
    );

    return Stack(
      fit: StackFit.expand,
      children: [
        FlutterMap(
          mapController: mapController,
          options: MapOptions(
            initialCenter: LatLng(
              position?.latitude ?? -6.17507499450385,
              position?.longitude ?? 106.82703458890673,
            ),
            initialZoom: 15,
          ),
          children: [
            TileLayer(
              urlTemplate:
                  'https://tile.openstreetmap.org/{z}/{x}/{y}.png', //! For demonstration only
              userAgentPackageName: switch (Platform.operatingSystem) {
                'android' => Environment.androidApplicationId,
                'ios' => Environment.iosApplicationId,
                _ => Environment.androidApplicationId,
              },
            ),
            RichAttributionWidget(
              attributions: [
                TextSourceAttribution(
                  'OpenStreetMap contributors',
                  onTap: () => context
                      .read<VerifyAttendanceCubit>()
                      .onMapContributorPressed(context),
                ),
              ],
            ),
            MarkerLayer(
              markers: [
                Marker(
                  point: LatLng(
                    position?.latitude ?? -6.17507499450385,
                    position?.longitude ?? 106.82703458890673,
                  ),
                  child: Icon(
                    Icons.location_pin,
                    color: context.color.primary,
                    size: ConstantSizes.s40,
                  ),
                ),
              ],
            ),
          ],
        ),
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  context.color.background,
                  context.color.background.withValues(alpha: 0.2),
                  Colors.transparent,
                  context.color.background.withValues(alpha: 0.2),
                  context.color.background,
                ],
                stops: const [0, 0.25, 0.5, 0.75, 1.0],
              ),
            ),
          ),
        ),
        Positioned(
          right: ConstantSizes.defaultPadding,
          bottom: ConstantSizes.defaultPadding,
          child: GestureDetector(
            onTap: () =>
                context.read<VerifyAttendanceCubit>().getCurrentPosition(),
            child: Container(
              padding: const EdgeInsets.all(ConstantSizes.s12),
              decoration: BoxDecoration(
                color: context.color.background,
                borderRadius: BorderRadius.circular(ConstantSizes.s12),
              ),
              child: Icon(Icons.my_location, color: context.color.white),
            ),
          ),
        ),
      ],
    );
  }
}
