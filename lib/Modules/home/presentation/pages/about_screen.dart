import 'package:WinWin/core/consts/app_assets.dart';
import 'package:WinWin/core/consts/app_const.dart';
import 'package:WinWin/core/routes/navigation_data.dart';
import 'package:WinWin/core/themes/app_colors.dart';
import 'package:WinWin/core/themes/app_textstyle.dart';
import 'package:flutter/material.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: MainAppBar(leftwidget: ,),
      body: Stack(
        children: [
          Container(
            padding: AppConsts.pagepadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // SizedBox(height: 100),
                const Spacer(flex: 3),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50),
                  child: Image.asset(AppAssets.Plogo),
                ),
                const Spacer(flex: 1),
                Text(
                  "About WIN WIN",
                  style: AppTextStyles.headlineLarge.copyWith(
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 40),
                Text(
                  'Shoppe _win win UI kit" is likely a user interface (UI) kit designed to facilitate the development of e-commerce or shopping-related applications. UI kits are collections of pre-designed elements, components, and templates that developers and designers can use to create consistent and visually appealing user interfaces.',

                  style: AppTextStyles.bodyLarge.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.half_black,
                  ),
                ),
                const Spacer(flex: 2),
              ],
            ),
          ),
          Positioned(
            top: 25,
            left: 15,
            child: InkWell(
              onTap: () {
                //! back
                pop(context);
              },
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: AppColors.prim1,
                  boxShadow: AppConsts.blackshadow,
                  borderRadius: AppConsts.raduis_medium,
                ),
                child: const Icon(Icons.arrow_back, color: AppColors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
