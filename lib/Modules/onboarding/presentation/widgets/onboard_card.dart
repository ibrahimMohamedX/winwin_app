import 'package:WinWin/core/routes/app_routes.dart';
import 'package:WinWin/core/routes/navigation_data.dart';
import 'package:WinWin/core/shared/widgets/components/main_button.dart';
import 'package:WinWin/core/themes/app_colors.dart';
import 'package:flutter/material.dart';

class OnboardCard extends StatelessWidget {
  const OnboardCard({
    super.key,
    required this.image,
    required this.title,
    required this.desc,
    this.gohome = false,
  });

  final String image;
  final String title;
  final String desc;
  final bool gohome;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(20),

      decoration: const BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 15,
            spreadRadius: 0,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Container(
        clipBehavior: Clip.antiAlias,
        width: MediaQuery.of(context).size.width * 0.8666666666666667,
        height: 615,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          color: AppColors.white,
        ),
        child: Container(
          child: Column(
            children: [
              Image.asset(
                image, //* var
                width: double.infinity,
                fit: BoxFit.cover,
                height: 340,
              ),
              const Spacer(),
              Text(
                title, //* var
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: 300,
                child: Text(
                  desc, //* var
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w300,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 10),
              //* check
              gohome
                  ? SizedBox(
                      width: 200,
                      child: MainButton(
                        text: "Let's start",
                        width_present: 0.536,
                        ontap: () {
                          //! go to main screen (for now)
                          pushAndRemoveUntil(context, AppRoutes.signup);
                        },
                      ),
                    )
                  : const SizedBox(),
              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }
}
