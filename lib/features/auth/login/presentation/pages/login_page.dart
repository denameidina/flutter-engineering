import 'package:morpheme_base/morpheme_base.dart';
import 'package:morpheme_extension/morpheme_extension.dart';
import 'package:morpheme_flutter_lite/core/components/components.dart';
import 'package:morpheme_flutter_lite/core/constants/constant_sizes.dart';
import 'package:morpheme_flutter_lite/core/global_variable.dart';
import 'package:flutter/material.dart';
import 'package:morpheme_flutter_lite/core/themes/morpheme_colors/src/morpheme_color.dart';
import 'package:morpheme_flutter_lite/core/extensions/localization_extension.dart';
import 'package:morpheme_flutter_lite/features/auth/component/header_section.dart';
import 'package:morpheme_flutter_lite/features/auth/login/presentation/bloc/login/login_bloc.dart';

import '../cubit/login_cubit.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage>
    with MorphemeStatePage<LoginPage, LoginCubit> {
  @override
  LoginCubit setCubit() => locator<LoginCubit>();

  @override
  Widget buildWidget(BuildContext context) {
    final emailKey = context.select((LoginCubit bloc) => bloc.emailKey);
    final passwordKey = context.select((LoginCubit bloc) => bloc.passwordKey);

    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: EdgeInsets.all(ConstantSizes.defaultPadding),
            child: Container(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Column(
                crossAxisAlignment: .start,
                mainAxisAlignment: .center,
                children: [
                  HeaderSection(
                    title: context.s.welcomeBack,
                    subtitle: context.s.signInSubtitle,
                  ),
                  AtomSpacing.vertical40(),
                  MoleculeTextField(
                    key: emailKey,
                    title: context.s.emailAddress,
                    keyboardType: .emailAddress,
                    textInputAction: .next,
                    decoration: InputDecoration(
                      hintText: context.s.enterYourEmail,
                    ),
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
                  MoleculeTextField(
                    key: passwordKey,
                    isPassword: true,
                    title: context.s.password,
                    textInputAction: .done,
                    decoration: InputDecoration(
                      hintText: context.s.passwordHint,
                    ),
                    validator: (context, value) {
                      if (value.isEmpty) {
                        return ValidatorValue.error(
                          context.s.passwordIsRequired,
                        );
                      } else if (value.length < 6) {
                        return ValidatorValue.error(
                          context.s.passwordMinLength,
                        );
                      }
                      return null;
                    },
                  ),
                  AtomSpacing.vertical16(),
                  Builder(
                    builder: (context) {
                      final loginState = context.watch<LoginBloc>().state;

                      return AtomButton.elevated(
                        isLoading: loginState.isLoading,
                        text: context.s.login,
                        onPressed: () =>
                            context.read<LoginCubit>().onLoginPressed(context),
                      );
                    },
                  ),

                  AtomSpacing.vertical16(),
                  AtomButton.text(
                    onPressed: () =>
                        context.read<LoginCubit>().onRegisterPressed(context),
                    textRich: [
                      TextSpan(
                        text: context.s.dontHaveAnAccount,
                        style: TextStyle(
                          fontWeight: FontWeight.normal,
                          color: context.color.white,
                        ),
                      ),
                      TextSpan(
                        text: context.s.register,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: context.color.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
