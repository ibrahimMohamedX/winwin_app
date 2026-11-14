import 'package:WinWin/core/services/cache/cache_helper.dart';
import 'package:WinWin/core/shared/widgets/animations/fadein_animated.dart';
import 'package:WinWin/core/shared/widgets/components/main_button.dart';
import 'package:WinWin/core/consts/app_assets.dart';
import 'package:WinWin/core/routes/navigation_data.dart';
import 'package:WinWin/core/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted && CacheHelper.getCachedUserModel() != null) {
        pushAndRemoveUntil(context, AppRoutes.main);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(flex: 2),
            Lottie.asset(
              AppLottie.LanimatedLogo,
              width: MediaQuery.of(context).size.width,
              repeat: false,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 80),
            FadeINAnimated(
              delay_milisec: 3000,
              widget: Column(
                children: [
                  SizedBox(
                    width: 335,
                    child: MainButton(
                      text: 'Let\'s get strarted',
                      width_present: 0.8933333333333333,
                      ontap: () {
                        pushTo(context, AppRoutes.onboarding);
                      },
                    ),
                  ),

                  const SizedBox(height: 20),
                  Row(
                    spacing: 10,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: () {
                          pushTo(context, AppRoutes.login);
                        },
                        child: const Text(
                          'I already have an account',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      SvgPicture.asset(AppIcons.Sarrow_right),
                    ],
                  ),
                ],
              ),
            ),
            const Spacer(flex: 1),
            Lottie.asset(
              AppLottie.Lwelcome,
              width: 150,
              repeat: false,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
