import 'package:WinWin/core/consts/app_const.dart';
import 'package:WinWin/core/routes/navigation_data.dart';
import 'package:WinWin/core/themes/app_colors.dart';
import 'package:WinWin/core/themes/app_textstyle.dart';
import 'package:flutter/material.dart';

class HowworkScreen extends StatelessWidget {
  const HowworkScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: SafeArea(
          child: Padding(
            padding: AppConsts.pagepadding,
            child: Row(
              children: [
                InkWell(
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
              ],
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: AppConsts.pagepadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 25,
            children: [
              const SizedBox(height: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'How it works',
                    style: AppTextStyles.headlineLarge,
                  ),
                  Text(
                    'Your journey to buy or sell is just 3 simple steps away.',
                    style: AppTextStyles.labelMedium.copyWith(
                      color: AppColors.half_black,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              _infoItem(
                index: 1,
                icon: Icons.person,
                title: 'Create an account',
                description: 'Sign up with your email address or phone number',
              ),
              _infoItem(
                index: 2,
                icon: Icons.search,
                title: 'Post an Ad',
                description:
                    'Add clear photos, a catchy title, and a fair price for your item.',
              ),
              _infoItem(
                index: 3,
                icon: Icons.attach_money_outlined,
                title: 'Sell & Earn',
                description:
                    'Chat securely with buyers, agree on a deal, and make cash.',
              ),
              const Spacer(),
              Align(
                alignment: Alignment.center,
                child: Column(
                  children: [
                    Text(
                      'Win Win',
                      style: AppTextStyles.headlineSmall.copyWith(
                        color: AppColors.accent,
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Container _infoItem({
    required int index,
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      width: double.infinity,
      padding: AppConsts.padd_marg,
      decoration: BoxDecoration(
        color: AppColors.hover1,
        border: Border.all(color: AppColors.hover2),
        borderRadius: AppConsts.raduis_small,
        boxShadow: AppConsts.prim1shadow,
      ),
      child: Stack(
        children: [
          Column(
            spacing: 5,
            children: [
              const SizedBox(width: double.infinity),
              CircleAvatar(radius: 35, child: Icon(icon, size: 40)),
              Text(title, style: AppTextStyles.bodyLarge),
              Text(
                description,
                textAlign: TextAlign.center,
                style: AppTextStyles.labelMedium.copyWith(
                  color: AppColors.half_black,
                ),
              ),
            ],
          ),
          Positioned(
            right: 0,
            child: CircleAvatar(
              backgroundColor: AppColors.dark_blue,
              child: Center(
                child: Text(
                  '$index',
                  style: AppTextStyles.headlineMedium.copyWith(
                    color: AppColors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
