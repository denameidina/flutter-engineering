import 'package:flutter/material.dart';
import 'package:morpheme_base/morpheme_base.dart';
import 'package:morpheme_flutter_lite/core/components/atoms/atoms.dart';
import 'package:morpheme_flutter_lite/core/themes/morpheme_colors/src/morpheme_color.dart';
import 'package:morpheme_flutter_lite/core/extensions/localization_extension.dart';
import '../cubit/profile_cubit.dart';

class ProfileInfoSection extends StatelessWidget {
  const ProfileInfoSection({super.key});

  @override
  Widget build(BuildContext context) {
    final profile = context.select((ProfileCubit cubit) => cubit.state.profile);

    return Container(
      decoration: BoxDecoration(
        color: context.color.fillTextField,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.color.border),
      ),
      child: Column(
        children: [
          _BuildRow(
            icon: Icons.badge_outlined,
            label: context.s.nip,
            value: profile?.data?.nip ?? '-',
          ),
          Divider(height: 1, color: context.color.border),
          _BuildRow(
            icon: Icons.business_outlined,
            label: context.s.division,
            value: profile?.data?.division ?? '-',
          ),
          Divider(height: 1, color: context.color.border),
          _BuildRow(
            icon: Icons.email_outlined,
            label: 'Email',
            value: profile?.data?.email ?? '-',
          ),
          Divider(height: 1, color: context.color.border),
          _BuildRow(
            icon: Icons.calendar_month_outlined,
            label: context.s.joined,
            value: profile?.data?.createdAt ?? '-',
          ),
        ],
      ),
    );
  }
}

class _BuildRow extends StatelessWidget {
  const _BuildRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: context.color.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: context.color.primary, size: 20),
          ),
          AtomSpacing.horizontal16(),
          AtomText.bodyMedium(
            label,
            style: TextStyle(color: context.color.grey),
          ),
          AtomSpacing.horizontal16(),
          Expanded(
            child: AtomText.bodyLargeSemiBold(
              value,
              textAlign: TextAlign.right,
              maxLines: 1,
            ),
          ),
        ],
      ),
    );
  }
}
