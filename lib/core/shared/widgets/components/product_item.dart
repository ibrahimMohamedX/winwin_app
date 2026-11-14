import 'dart:ui';
import 'package:WinWin/Modules/categories/domain/entitie/product_entite.dart';
import 'package:WinWin/Modules/main/presentation/cubit/saved/saved_cubit.dart';
import 'package:WinWin/core/consts/app_assets.dart';
import 'package:WinWin/core/routes/app_routes.dart';
import 'package:WinWin/core/routes/navigation_data.dart';
import 'package:WinWin/core/themes/app_colors.dart';
import 'package:WinWin/core/themes/app_textstyle.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' as intl;

class ProductItem extends StatelessWidget {
  const ProductItem({super.key, required this.product});

  final ProductEntite product;

  @override
  Widget build(BuildContext context) {
    final savedCubit = context.watch<SavedCubit>();
    //* Check if product exists in local wishlist
    final isSaved = savedCubit.isProductSaved(product);
    bool isRTL = intl.Bidi.detectRtlDirectionality(product.title);

    return Container(
      width: 200,
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(32),
          onTap: () {
            //* Restrict navigation if item is unavailable
            if (product.isSold) return;
            //! Navigate ProductDetails
            pushTo(context, AppRoutes.product, product);
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //* Visual container for product imagery and badges
              Expanded(
                flex: 12,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child:
                              product.images.isNotEmpty &&
                                  product.images[0].startsWith('https://')
                              ? CachedNetworkImage(
                                  imageUrl: product.images[0],
                                  fit: BoxFit.cover,
                                  placeholder: (context, url) => Container(
                                    color: AppColors.hover1,
                                    child: const Center(
                                      child: SizedBox(
                                        width: 24,
                                        height: 24,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 1.5,
                                        ),
                                      ),
                                    ),
                                  ),
                                  errorWidget: (context, url, error) =>
                                      Container(
                                        color: AppColors.hover1,
                                        child: const Icon(
                                          Icons.image_not_supported_outlined,
                                          color: AppColors.gray,
                                        ),
                                      ),
                                )
                              : Image.asset(
                                  AppAssets.Pshoes1,
                                  fit: BoxFit.cover,
                                ),
                        ),
                      ),
                    ),

                    //* Modern floating favorite interaction
                    Positioned(
                      top: 16,
                      right: 16,
                      child: GestureDetector(
                        onTap: () {
                          //! Trigger FavoriteAction
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(100),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.8),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                isSaved
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: isSaved ? Colors.red : AppColors.gray,
                                size: 18,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    //* Condition pill badge
                    if (product.condition.isNotEmpty)
                      Positioned(
                        top: 20,
                        left: 16,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.dark_blue,
                            borderRadius: BorderRadius.circular(100),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.dark_blue.withOpacity(0.2),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Text(
                            product.condition.toUpperCase(),
                            style: AppTextStyles.labelSmall.copyWith(
                              color: AppColors.white,
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ),

                    //* Sold out glassmorphism overlay
                    if (product.isSold)
                      Positioned.fill(
                        child: Container(
                          margin: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.4),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Center(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: BackdropFilter(
                                filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 8,
                                  ),
                                  color: Colors.white.withOpacity(0.1),
                                  child: Text(
                                    'SOLD',
                                    style: AppTextStyles.headlineSmall.copyWith(
                                      color: AppColors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: 2,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              //* Content and metadata section
              Expanded(
                flex: 8,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.black,
                        ),
                        textDirection: isRTL
                            ? TextDirection.rtl
                            : TextDirection.ltr,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        product.description ?? '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.labelSmall.copyWith(
                          color: AppColors.gray.withOpacity(0.7),
                        ),
                        textDirection: isRTL
                            ? TextDirection.rtl
                            : TextDirection.ltr,
                      ),
                      const Spacer(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '\$${product.price}',
                            style: AppTextStyles.bodyLarge.copyWith(
                              color: AppColors.prim1,
                              fontWeight: FontWeight.w900,
                              fontSize: 18,
                            ),
                          ),
                          if (product.category.isNotEmpty)
                            Container(
                              width: 60,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.hover1.withOpacity(0.5),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                product.category,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.labelSmall.copyWith(
                                  color: AppColors.prim1,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Divider(color: Colors.grey.withOpacity(0.1), height: 1),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          const Icon(
                            Icons.person_outline,
                            size: 14,
                            color: AppColors.gray,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              product.auther?.name?.split(' ')[0] ?? 'Seller',
                              style: AppTextStyles.labelSmall.copyWith(
                                color: AppColors.gray,
                                fontWeight: FontWeight.w500,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const Icon(
                            Icons.history,
                            size: 14,
                            color: AppColors.gray,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            product.date ?? '',
                            style: AppTextStyles.labelSmall.copyWith(
                              color: AppColors.gray,
                              fontSize: 10,
                            ),
                          ),
                        ],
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
