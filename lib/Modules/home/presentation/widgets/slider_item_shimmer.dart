import 'package:WinWin/core/consts/app_const.dart';
import 'package:WinWin/core/themes/app_colors.dart';
import 'package:WinWin/core/themes/app_responsive.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class SliderProductShimmer extends StatelessWidget {
  const SliderProductShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final Color baseColor = AppColors.accent.withValues(alpha: 0.8);
    final Color highlightColor = AppColors.accent.withValues(alpha: 0.2);

    return ClipRRect(
      borderRadius: AppConsts.raduis_medium,
      child: Container(
        padding: AppConsts.padd_marg_small,
        decoration: BoxDecoration(
          borderRadius: AppConsts.raduis_medium,
          color: AppColors.white,
          boxShadow: AppConsts.blackshadow,
          border: AppConsts.border_accent,
        ),
        width: Responsive.ResponsiveWidth(
          context: context,
          width: 0.8863636363636364,
        ),
        height: 210,
        child: Shimmer.fromColors(
          baseColor: baseColor,
          highlightColor: highlightColor,
          child: Row(
            spacing: 5,
            children: [
              //* Left Side: Image Skeleton
              Expanded(
                child: Container(
                  height: 175,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: AppConsts.raduis_small,
                  ),
                ),
              ),

              //* Right Side: Content Skeleton
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      //* Title line
                      Container(
                        width: double.infinity,
                        height: 18,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),

                      //* Description line
                      Container(
                        width: 100,
                        height: 14,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),

                      //* Price line
                      Container(
                        width: 80,
                        height: 20,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),

                      //* Category Chip Skeleton
                      Container(
                        padding: AppConsts.padd_marg_small,
                        width: 90,
                        height: 35,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: AppConsts.raduis_small,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
