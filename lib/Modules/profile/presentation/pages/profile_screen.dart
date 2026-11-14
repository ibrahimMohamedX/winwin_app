import 'dart:io';

import 'package:WinWin/Modules/auth/domain/entities/user_entitie.dart';
import 'package:WinWin/Modules/auth/presentation/cubit/user_cubit/user_cubit.dart';
import 'package:WinWin/Modules/categories/presentation/cubit/product/products_cubit.dart';
import 'package:WinWin/core/consts/app_const.dart';
import 'package:WinWin/core/routes/app_routes.dart';
import 'package:WinWin/core/routes/navigation_data.dart';
import 'package:WinWin/core/services/cache/cache_helper.dart';
import 'package:WinWin/core/shared/widgets/animations/fadein_animated.dart';
import 'package:WinWin/core/shared/widgets/components/product_item.dart';
import 'package:WinWin/core/shared/widgets/components/seemore_button.dart';
import 'package:WinWin/core/themes/app_colors.dart';
import 'package:WinWin/core/themes/app_textstyle.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, required this.seller});
  final SellerEntitiy? seller;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  SellerEntitiy? _currentUser;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  void _loadUserData() {
    final cachedUser = CacheHelper.getCachedUserModel();
    if (cachedUser?.id == widget.seller?.id) {
      _currentUser = cachedUser;
    } else {
      _currentUser = widget.seller;
    }
  }

  @override
  void didUpdateWidget(ProfileScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.seller != widget.seller) {
      _loadUserData();
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isMyProfile =
        CacheHelper.getCachedUserModel()?.id == widget.seller?.id;

    final displayUser = isMyProfile
        ? CacheHelper.getCachedUserModel()
        : _currentUser;

    return Scaffold(
      backgroundColor: AppColors.light_bg,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          //* Header
          SliverAppBar(
            expandedHeight: 320,
            pinned: true,
            stretch: true,
            backgroundColor: AppColors.dark_blue,
            leading: canpop(context)
                ? Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: Center(
                      child: IconButton.filled(
                        style: IconButton.styleFrom(
                          backgroundColor: AppColors.prim1,
                          shape: RoundedRectangleBorder(
                            borderRadius: AppConsts.raduis_medium,
                          ),
                        ),
                        onPressed: () {
                          //! Back
                          pop(context);
                        },
                        icon: const Icon(
                          Icons.arrow_back,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  )
                : null,
            flexibleSpace: FlexibleSpaceBar(
              stretchModes: const [
                StretchMode.zoomBackground,
                StretchMode.blurBackground,
              ],
              background: _buildHeaderBackground(displayUser),
            ),
          ),

          //* bio
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 10,
                children: [
                  const Text('About me', style: AppTextStyles.bodyLarge),
                  Text(
                    displayUser?.bio ?? '',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.half_black,
                    ),
                    maxLines: 5,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),

          //* Stats Grid
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            sliver: SliverGrid.count(
              crossAxisCount: 2,
              mainAxisSpacing: 15,
              crossAxisSpacing: 15,
              childAspectRatio: 1.6,
              children: [
                _buildStatCard(
                  icon: Icons.ads_click_rounded,
                  color: AppColors.second,
                  title: displayUser?.products?.length.toString() ?? '0',
                  label: 'Active Ads',
                ),
                _buildStatCard(
                  icon: Icons.star_rounded,
                  color: const Color(0xFFFCC03E),
                  title: '4.8',
                  label: 'Rating',
                ),
              ],
            ),
          ),

          //* Navigation Actions
          if (isMyProfile)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 15, 20, 0),
                child: _buildActionTile(
                  title: 'Account Settings',
                  icon: Icons.settings_suggest_outlined,
                  onTap: () {
                    //! NavToAccount
                    pushTo(context, AppRoutes.acount).then((value) {
                      setState(() {});
                    });
                  },
                ),
              ),
            ),

          //* Items Section
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Column(
                children: [
                  const SectionTitle(
                    title: 'Seller Items',
                    see_rightwidget: false,
                  ),
                  _buildProductList(context, displayUser),
                ],
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 50)),
        ],
      ),
    );
  }

  Widget _buildHeaderBackground(SellerEntitiy? displayUser) {
    final userCubit = context.read<UserCubit>();
    return Stack(
      fit: StackFit.expand,
      children: [
        //* Cover
        (displayUser?.bgImage != null &&
                displayUser!.bgImage!.startsWith('https://'))
            ? CachedNetworkImage(
                imageUrl: displayUser.bgImage!,
                fit: BoxFit.cover,
                color: Colors.black.withValues(alpha: 0.3),
                colorBlendMode: BlendMode.darken,
              )
            : userCubit.profile_image != null
            ? Container(
                decoration: BoxDecoration(
                  color: AppColors.hover2,
                  borderRadius: AppConsts.raduis_small,
                  image: DecorationImage(
                    image: Image.file(
                      File(userCubit.profile_image!.path),
                    ).image,
                    fit: BoxFit.cover,
                  ),
                ),
              )
            : Container(color: AppColors.accent),

        //* Identity
        Positioned(
          bottom: 25,
          left: 20,
          right: 20,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.white, width: 3),
                  boxShadow: AppConsts.blackshadow,
                ),
                child: CircleAvatar(
                  radius: 50,
                  backgroundColor: AppColors.white,
                  backgroundImage:
                      (displayUser?.image != null &&
                          displayUser!.image!.startsWith('https://'))
                      ? CachedNetworkImageProvider(displayUser.image!)
                      : userCubit.user_image != null
                      ? Image.file(File(userCubit.user_image!.path)).image
                      : null,
                  child:
                      (displayUser?.image == null &&
                          userCubit.profile_image != null)
                      ? Text(
                          displayUser?.name != null &&
                                  displayUser!.name!.length > 1
                              ? displayUser.name!.substring(0, 1).toUpperCase()
                              : 'W',
                          style: AppTextStyles.headlineLarge,
                        )
                      : null,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            displayUser?.name ?? '',
                            style: AppTextStyles.headlineMedium.copyWith(
                              color: AppColors.white,
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (displayUser?.isVerified == true) ...[
                          const SizedBox(width: 6),
                          const Icon(
                            Icons.verified,
                            color: Colors.blue,
                            size: 22,
                          ),
                        ],
                      ],
                    ),
                    Text(
                      displayUser?.email ?? '',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.white.withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required Color color,
    required String title,
    required String label,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: AppConsts.raduis_medium,
        boxShadow: AppConsts.blackshadow,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(width: 12),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextStyles.headlineSmall.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                label,
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.half_black,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionTile({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      tileColor: AppColors.white,
      shape: RoundedRectangleBorder(borderRadius: AppConsts.raduis_medium),
      leading: CircleAvatar(
        backgroundColor: AppColors.prim1.withValues(alpha: 0.1),
        child: Icon(icon, color: AppColors.prim1),
      ),
      title: Text(
        title,
        style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600),
      ),
      trailing: const Icon(
        Icons.chevron_right_rounded,
        color: AppColors.half_black,
      ),
    );
  }

  Widget _buildProductList(BuildContext context, SellerEntitiy? displayUser) {
    if (displayUser?.products == null || displayUser!.products!.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          children: [
            Icon(
              Icons.inventory_2_outlined,
              size: 60,
              color: AppColors.accent.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 10),
            const Text(
              'No active items found',
              style: AppTextStyles.bodyMedium,
            ),
          ],
        ),
      );
    }

    return SizedBox(
      height: 325,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: displayUser.products!.length,
        separatorBuilder: (_, __) => const SizedBox(width: 15),
        itemBuilder: (context, index) {
          final product = context.read<ProductsCubit>().getProductById(
            displayUser.products![index].id,
          );
          return FadeINAnimated(
            delay_milisec: AppConsts.fadeinDelay + (index * 80),
            widget: ProductItem(product: product),
          );
        },
      ),
    );
  }
}
