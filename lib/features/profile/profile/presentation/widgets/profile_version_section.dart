import 'package:flutter/material.dart';
import 'package:morpheme_flutter_lite/core/components/atoms/atoms.dart';
import 'package:morpheme_flutter_lite/core/themes/morpheme_colors/src/morpheme_color.dart';

class ProfileVersionSection extends StatelessWidget {
  const ProfileVersionSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const AtomText.bodyLargeSemiBold('Nafanesia Work'),
        AtomSpacing.vertical4(),
        AtomText.bodyMedium(
          'v1.0.0 (Build 2026.01.05)',
          style: TextStyle(color: context.color.grey),
        ),
      ],
    );
  }
}
