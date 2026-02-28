import 'package:flutter/material.dart';
import 'package:morpheme_flutter_lite/core/components/atoms/atoms.dart';
import 'package:morpheme_flutter_lite/core/constants/constant_sizes.dart';
import 'package:morpheme_flutter_lite/core/themes/morpheme_colors/src/morpheme_color.dart';
import 'package:morpheme_flutter_lite/core/extensions/localization_extension.dart';

class HistorySummarySection extends StatelessWidget {
  const HistorySummarySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: ConstantSizes.s8,
      children: [
        Expanded(
          child: _StatCard(
            title: context.s.present,
            count: '22',
            icon: Icons.check_circle,
            iconColor: context.color.success,
          ),
        ),
        Expanded(
          child: _StatCard(
            title: context.s.late,
            count: '4',
            icon: Icons.warning_rounded,
            iconColor: context.color.error,
          ),
        ),
        Expanded(
          child: _StatCard(
            title: context.s.absent,
            count: '0',
            icon: Icons.cancel,
            iconColor: context.color.grey,
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.title,
    required this.count,
    required this.icon,
    required this.iconColor,
  });

  final String title;
  final String count;
  final IconData icon;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(ConstantSizes.s12),
          decoration: BoxDecoration(
            color: context.color.fillTextField,
            borderRadius: BorderRadius.circular(ConstantSizes.s8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AtomText.bodySmall(title, maxLines: 1),
              AtomSpacing.vertical8(),
              AtomText.heading2(count),
            ],
          ),
        ),
        Positioned(
          right: ConstantSizes.s12,
          top: ConstantSizes.s12,
          child: Icon(
            icon,
            color: iconColor.withValues(alpha: 0.3),
            size: ConstantSizes.s20,
          ),
        ),
      ],
    );
  }
}
