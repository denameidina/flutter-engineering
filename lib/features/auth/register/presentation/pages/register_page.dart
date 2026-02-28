import 'package:morpheme_base/morpheme_base.dart';
import 'package:morpheme_extension/morpheme_extension.dart';
import 'package:morpheme_flutter_lite/core/components/components.dart';
import 'package:morpheme_flutter_lite/core/constants/constant_sizes.dart';
import 'package:morpheme_flutter_lite/core/global_variable.dart';
import 'package:flutter/material.dart';
import 'package:morpheme_flutter_lite/core/themes/morpheme_colors/src/morpheme_color.dart';
import 'package:morpheme_flutter_lite/core/extensions/localization_extension.dart';
import 'package:morpheme_flutter_lite/features/auth/component/header_section.dart';
import 'package:morpheme_flutter_lite/features/auth/register/domain/entities/list_company_entity.dart';
import 'package:morpheme_flutter_lite/features/auth/register/presentation/bloc/list_company/list_company_bloc.dart';
import 'package:morpheme_flutter_lite/features/auth/register/presentation/bloc/register/register_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../cubit/register_cubit.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage>
    with MorphemeStatePage<RegisterPage, RegisterCubit> {
  @override
  RegisterCubit setCubit() => locator<RegisterCubit>();

  @override
  Widget buildWidget(BuildContext context) {
    final fullNameKey = context.select(
      (RegisterCubit bloc) => bloc.fullNameKey,
    );
    final emailKey = context.select((RegisterCubit bloc) => bloc.emailKey);
    final nipKey = context.select((RegisterCubit bloc) => bloc.nipKey);
    final divisionKey = context.select(
      (RegisterCubit bloc) => bloc.divisionKey,
    );
    final passwordKey = context.select(
      (RegisterCubit bloc) => bloc.passwordKey,
    );
    final companyKey = context.select((RegisterCubit bloc) => bloc.companyKey);

    return Scaffold(
      appBar: AppBar(title: Text(context.s.register)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(ConstantSizes.defaultPadding),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              HeaderSection(
                title: context.s.createAccount,
                subtitle: context.s.registerSubtitle,
              ),
              AtomSpacing.vertical24(),
              MoleculeTextField(
                key: fullNameKey,
                title: context.s.fullName,
                textInputAction: .next,
                decoration: InputDecoration(
                  hintText: context.s.enterYourFullName,
                ),
                validator: (context, value) {
                  if (value.isEmpty) {
                    return ValidatorValue.error(context.s.fullNameIsRequired);
                  }
                  return null;
                },
              ),
              AtomSpacing.vertical16(),
              MoleculeTextField(
                key: emailKey,
                title: context.s.emailAddress,
                keyboardType: .emailAddress,
                textInputAction: .next,
                decoration: InputDecoration(hintText: context.s.enterYourEmail),
                validator: (context, value) {
                  if (value.isEmpty) {
                    return ValidatorValue.error(context.s.emailIsRequired);
                  } else if (!value.isEmail) {
                    return ValidatorValue.error(context.s.emailIsInvalid);
                  }
                  return null;
                },
              ),
              AtomSpacing.vertical16(),
              Builder(
                builder: (context) {
                  final listCompanyState = context
                      .watch<ListCompanyBloc>()
                      .state;

                  final listCompany = context.select(
                    (RegisterCubit bloc) => bloc.state.listCompany,
                  );

                  return Skeletonizer(
                    enabled: listCompanyState.isLoading,
                    child: MoleculeDropdown<DataListCompany>(
                      key: companyKey,
                      title: context.s.company,
                      decoration: InputDecoration(
                        hintText: context.s.selectYourCompany,
                      ),
                      validator: (context, value) {
                        if (value == null) {
                          return ValidatorValue.error(
                            context.s.companyIsRequired,
                          );
                        }
                        return null;
                      },
                      items: listCompany
                          .map(
                            (company) => DropdownMenuItem(
                              value: company,
                              child: Text(company.name ?? ''),
                            ),
                          )
                          .toList(),
                    ),
                  );
                },
              ),
              AtomSpacing.vertical16(),
              MoleculeTextField(
                key: nipKey,
                title: context.s.nip,
                keyboardType: .number,
                textInputAction: .next,
                decoration: InputDecoration(hintText: context.s.enterYourNip),
                validator: (context, value) {
                  if (value.isEmpty) {
                    return ValidatorValue.error(context.s.nipIsRequired);
                  }
                  return null;
                },
              ),
              AtomSpacing.vertical16(),
              MoleculeTextField(
                key: divisionKey,
                title: context.s.division,
                textInputAction: .next,
                decoration: InputDecoration(
                  hintText: context.s.enterYourDivision,
                ),
                validator: (context, value) {
                  if (value.isEmpty) {
                    return ValidatorValue.error(context.s.divisionIsRequired);
                  }
                  return null;
                },
              ),
              AtomSpacing.vertical16(),
              MoleculeTextField(
                key: passwordKey,
                title: context.s.password,
                textInputAction: .done,
                decoration: InputDecoration(
                  hintText: context.s.enterYourPassword,
                ),
                validator: (context, value) {
                  if (value.isEmpty) {
                    return ValidatorValue.error(context.s.passwordIsRequired);
                  } else if (value.length < 6) {
                    return ValidatorValue.error(context.s.passwordMinLength);
                  }
                  return null;
                },
              ),
              AtomSpacing.vertical16(),
              Builder(
                builder: (context) {
                  final registerState = context.watch<RegisterBloc>().state;

                  return AtomButton.elevated(
                    isLoading: registerState.isLoading,
                    text: context.s.register,
                    onPressed: () => context
                        .read<RegisterCubit>()
                        .onRegisterPressed(context),
                  );
                },
              ),
              AtomSpacing.vertical16(),
              AtomButton.text(
                textRich: [
                  TextSpan(
                    text: context.s.alreadyHaveAnAccount,
                    style: TextStyle(
                      color: context.color.white,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  TextSpan(
                    text: context.s.login,
                    style: TextStyle(
                      color: context.color.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
                onPressed: () =>
                    context.read<RegisterCubit>().onLoginPressed(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
