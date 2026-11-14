import 'package:WinWin/Modules/auth/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:WinWin/core/consts/app_assets.dart';
import 'package:WinWin/core/consts/app_const.dart';
import 'package:WinWin/core/routes/app_routes.dart';
import 'package:WinWin/core/routes/navigation_data.dart';
import 'package:WinWin/core/shared/widgets/components/main_button.dart';
import 'package:WinWin/core/shared/widgets/components/main_textfiled.dart';
import 'package:WinWin/core/themes/app_colors.dart';
import 'package:WinWin/core/themes/app_responsive.dart';
import 'package:WinWin/core/themes/app_textstyle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          //* shapes
          Positioned(
            top: 0,
            left: 20,
            child: SvgPicture.asset(AppShapes.Sauth_top1),
          ),
          Positioned(
            top: 0,
            left: 0,
            child: SvgPicture.asset(AppShapes.Sonboard_top),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: SvgPicture.asset(AppShapes.Sonboard_bottom),
          ),
          //* body
          SizedBox(
            width: Responsive.ResponsiveWidth(context: context),
            child: Padding(
              padding: AppConsts.pagepadding,
              child: Form(
                key: formKey,
                child: Column(
                  spacing: 10,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'login',
                      style: AppTextStyles.headlineLarge.copyWith(
                        fontSize: 35,
                        color: AppColors.black,
                      ),
                    ),
                    Row(
                      spacing: 10,
                      children: [
                        Text(
                          'Good to see you back!',
                          style: AppTextStyles.headlineSmall.copyWith(
                            color: AppColors.black,
                          ),
                        ),
                        const Icon(Icons.favorite, color: AppColors.black),
                      ],
                    ),
                    const SizedBox(height: 10),
                    //* email
                    MainTextField(
                      controller: emailController,
                      hintText: 'Email',
                    ),
                    //* password
                    MainTextField(
                      controller: passwordController,
                      hintText: 'Password',
                    ),
                    const SizedBox(height: 20),
                    BlocBuilder<AuthCubit, AuthState>(
                      builder: (context, state) {
                        return MainButton(
                          isLoading: state is AuthLoading,
                          text: 'login',
                          ontap: () {
                            if (formKey.currentState!.validate()) {
                              context.read<AuthCubit>().Login(
                                context,
                                email: emailController.text,
                                password: passwordController.text,
                              );
                            }
                          },
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    //* or divider
                    _orDriver(),
                    InkWell(
                      onTap: () {
                        pushAndRemoveUntil(context, AppRoutes.signup);
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Don\'t have an account? ',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.black,
                            ),
                          ),
                          Text(
                            'Sign Up',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.prim1,
                            ),
                          ),
                        ],
                      ),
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

  Row _orDriver() {
    return const Row(
      children: [
        Expanded(child: Divider(thickness: 1, color: AppColors.accent)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'or',
            style: TextStyle(
              color: AppColors.gray,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(child: Divider(thickness: 1, color: AppColors.accent)),
      ],
    );
  }
}
