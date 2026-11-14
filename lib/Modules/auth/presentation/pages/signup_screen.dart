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
import 'package:WinWin/core/utils/enums/validator_enum.dart';
import 'package:WinWin/core/utils/toast_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formkey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final cinfromPasswordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    cinfromPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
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
                key: _formkey,
                child: Column(
                  spacing: 10,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Create Account',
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
                    //* name
                    MainTextField(
                      controller: nameController,
                      isRequired: true,
                      hintText: 'Full Name',
                    ),
                    //* email
                    MainTextField(
                      controller: emailController,
                      type: ValidatorType.email,
                      hintText: 'Email',
                    ),
                    //* password
                    MainTextField(
                      controller: passwordController,
                      hintText: 'Password',
                    ),
                    //* confirm password
                    MainTextField(
                      controller: cinfromPasswordController,
                      hintText: 'Confirm Password',
                    ),
                    const SizedBox(height: 20),
                    BlocBuilder<AuthCubit, AuthState>(
                      builder: (context, state) {
                        return MainButton(
                          isLoading: state is AuthLoading,
                          text: 'Sign Up',
                          ontap: () {
                            if (_formkey.currentState!.validate()) {
                              if (passwordController.text !=
                                  cinfromPasswordController.text) {
                                ToastManager.showError(
                                  'passwords do not match',
                                );
                                return;
                              }
                              context.read<AuthCubit>().Signup(
                                context,
                                name: nameController.text,
                                email: emailController.text,
                                password: passwordController.text,
                              );
                            }
                          },
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    InkWell(
                      onTap: () {
                        pushAndRemoveUntil(context, AppRoutes.login);
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Already have an account? ',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.black,
                            ),
                          ),
                          Text(
                            'Login',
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
}
