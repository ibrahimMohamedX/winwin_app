import 'package:WinWin/Modules/categories/domain/entitie/product_entite.dart';
import 'package:WinWin/core/consts/app_assets.dart';
import 'package:WinWin/core/consts/app_const.dart';
import 'package:WinWin/core/routes/app_routes.dart';
import 'package:WinWin/core/routes/navigation_data.dart';
import 'package:WinWin/core/shared/widgets/animations/fadein_animated.dart';
import 'package:WinWin/core/themes/app_colors.dart';
import 'package:WinWin/core/themes/app_responsive.dart';
import 'package:WinWin/core/themes/app_textstyle.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SliderItem extends StatelessWidget {
  const SliderItem({
    super.key,
    required this.products,
    required this.itemIndex,
    required this.isRTL,
  });

  final List<ProductEntite> products;
  final int itemIndex;
  final bool isRTL;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        //! go to products screen
        pushTo(context, AppRoutes.product, products[itemIndex]);
        // log(products[itemIndex].auther?.id.toString() ?? '');
      },
      child: FadeINAnimated(
        delay_milisec: AppConsts.fadeinDelay,
        widget: ClipRRect(
          borderRadius: AppConsts.raduis_medium,
          child: AnimatedContainer(
            padding: AppConsts.padd_marg_small,
            duration: AppConsts.duration,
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
            height: 230,
            child: Row(
              spacing: 5,
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: AppConsts.raduis_small,
                    child:
                        (products[itemIndex].images.isNotEmpty &&
                            products[itemIndex].images[0].startsWith(
                              'https://',
                            ))
                        ? CachedNetworkImage(
                            imageUrl: products[itemIndex].images[0],
                            fit: BoxFit.cover,
                            height: 175,
                            placeholder: (context, url) => const Center(
                              child: CircularProgressIndicator(),
                            ),
                            errorWidget: (context, url, error) =>
                                const Icon(Icons.error),
                          )
                        : Image.asset(AppAssets.Pshoes1),
                  ),
                ),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: AppConsts.raduis_medium,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        //* title
                        Text(
                          products[itemIndex].title,
                          style: AppTextStyles.headlineMedium,
                          textDirection: isRTL
                              ? TextDirection.rtl
                              : TextDirection.rtl,
                          overflow: TextOverflow.ellipsis,
                        ),
                        //* descriprion
                        Text(
                          products[itemIndex].description ?? '',
                          textDirection: isRTL
                              ? TextDirection.rtl
                              : TextDirection.rtl,
                          maxLines: 1,
                          style: AppTextStyles.bodyLarge,
                          overflow: TextOverflow.ellipsis,
                        ),
                        //* price and category
                        Text(
                          '\$ ${products[itemIndex].price}'
                          ' EGP',
                          style: AppTextStyles.headlineMedium.copyWith(
                            color: AppColors.prim1,
                          ),
                        ),
                        Container(
                          padding: AppConsts.padd_marg_small,
                          decoration: BoxDecoration(
                            color: AppColors.hover2,
                            borderRadius: AppConsts.raduis_small,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            spacing: 5,
                            children: [
                              SvgPicture.asset(AppIcons.Scategory, width: 20),
                              Text(
                                products[itemIndex].category,
                                style: AppTextStyles.labelMedium.copyWith(
                                  color: AppColors.black,
                                ),
                              ),
                            ],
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
      ),
    );
  }
}
