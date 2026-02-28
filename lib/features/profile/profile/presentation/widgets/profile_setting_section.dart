import 'package:flutter/material.dart';
import 'package:morpheme_base/morpheme_base.dart';
import 'package:morpheme_flutter_lite/core/components/components.dart';
import 'package:morpheme_flutter_lite/core/extensions/localization_extension.dart';
import 'package:morpheme_flutter_lite/core/global_cubit/global_cubit.dart';
import 'package:morpheme_flutter_lite/core/themes/morpheme_themes/morpheme_themes.dart';
import 'package:morpheme_flutter_lite/features/profile/profile/presentation/cubit/profile_cubit.dart';

class ProfileSettingSection extends StatelessWidget {
  const ProfileSettingSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<GlobalCubit>().state.theme;
    final locale = context.watch<GlobalCubit>().state.locale;

    return Column(
      children: [
        MoleculeDropdown(
          initialValue: locale,
          title: context.s.language,
          items: [
            DropdownMenuItem(
              value: Locale('en'),
              child: Text(context.s.english),
            ),
            DropdownMenuItem(
              value: Locale('id'),
              child: Text(context.s.indonesian),
            ),
          ],
          onChanged: (value) =>
              context.read<ProfileCubit>().onLanguageChanged(context, value),
        ),
        AtomSpacing.vertical16(),
        MoleculeDropdown(
          initialValue: theme,
          title: context.s.theme,
          items: [
            DropdownMenuItem(
              value: MorphemeThemeLight(),
              child: Text(context.s.light),
            ),
            DropdownMenuItem(
              value: MorphemeThemeDark(),
              child: Text(context.s.dark),
            ),
          ],
          onChanged: (value) =>
              context.read<ProfileCubit>().onThemeChanged(context, value),
        ),
      ],
    );
  }
}
