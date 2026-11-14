import 'package:WinWin/Modules/auth/presentation/cubit/auth_cubit/auth_cubit.dart';
import 'package:WinWin/core/consts/app_const.dart';
import 'package:WinWin/core/routes/app_routes.dart';
import 'package:WinWin/core/routes/navigation_data.dart';
import 'package:WinWin/core/services/cache/cache_helper.dart';
import 'package:WinWin/core/themes/app_colors.dart';
import 'package:WinWin/core/themes/app_textstyle.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

class MainDrawer extends StatefulWidget {
  final PersistentTabController controller;
  final VoidCallback? onIndexChanged;

  const MainDrawer({super.key, required this.controller, this.onIndexChanged});

  @override
  State<MainDrawer> createState() => _MainDrawerState();
}

class _MainDrawerState extends State<MainDrawer> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: MediaQuery.sizeOf(context).width * 0.85,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      child: Column(
        children: [
          //* Header
          _buildPremiumHeader(),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 12),
              children: [
                //* Main Navigation
                _buildNavSection(),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                  child: Divider(thickness: 1, color: AppColors.accent),
                ),

                //* Support Section
                _buildInfoSection(),
              ],
            ),
          ),

          //* Footer
          _buildFooter(),
        ],
      ),
    );
  }

  Widget _buildPremiumHeader() {
    final user = CacheHelper.getCachedUserModel();
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 60, 24, 30),
      decoration: BoxDecoration(
        color: AppColors.prim1,
        borderRadius: const BorderRadius.only(bottomRight: Radius.circular(40)),
        boxShadow: [
          BoxShadow(
            color: AppColors.prim1.withValues(alpha: 0.3),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildUserAvatar(user?.image, user?.name),
          const SizedBox(height: 20),
          Text(
            user?.name ?? "Guest User",
            style: AppTextStyles.headlineSmall.copyWith(
              color: AppColors.white,
              fontWeight: FontWeight.bold,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            user?.email ?? "Welcome to WinWin",
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.white.withValues(alpha: 0.8),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildUserAvatar(String? imageUrl, String? name) {
    final bool hasValidImage =
        imageUrl != null &&
        imageUrl.isNotEmpty &&
        imageUrl.startsWith('https://');

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: const BoxDecoration(
        color: AppColors.white,
        shape: BoxShape.circle,
      ),
      child: CircleAvatar(
        radius: 40,
        backgroundColor: AppColors.light_bg,
        child: hasValidImage
            ? ClipRRect(
                borderRadius: BorderRadius.circular(40),
                child: CachedNetworkImage(
                  imageUrl: imageUrl,
                  fit: BoxFit.cover,
                  width: 80,
                  height: 80,
                  placeholder: (context, url) =>
                      const CircularProgressIndicator(strokeWidth: 2),
                  errorWidget: (context, url, error) =>
                      const Icon(Icons.person, size: 40),
                ),
              )
            : Text(
                name != null && name.length > 1
                    ? name.substring(0, 1).toUpperCase()
                    : 'W',
                style: AppTextStyles.headlineLarge.copyWith(
                  color: AppColors.prim1,
                ),
              ),
      ),
    );
  }

  Widget _buildNavSection() {
    return Column(
      children: [
        _buildNavTile(
          title: 'Home',
          icon: Icons.home_max_rounded,
          isActive: widget.controller.index == 0,
          onTap: () {
            //! jumpToHome
            widget.controller.jumpToTab(0);
            Navigator.pop(context);
            widget.onIndexChanged?.call();
          },
        ),
        _buildNavTile(
          title: 'Direct Chat',
          icon: Icons.chat_bubble_outline_rounded,
          isActive: widget.controller.index == 1,
          onTap: () {
            //! jumpToChat
            Navigator.pop(context);
            widget.controller.jumpToTab(1);
            widget.onIndexChanged?.call();
          },
        ),
        _buildNavTile(
          title: 'My Profile',
          icon: Icons.person_outline_rounded,
          isActive: widget.controller.index == 4,
          onTap: () {
            //! jumpToProfile
            widget.controller.jumpToTab(4);
            Navigator.pop(context);
            widget.onIndexChanged?.call();
          },
        ),
        _buildNavTile(
          title: 'Categories',
          icon: Icons.grid_view_rounded,
          isActive: false,
          onTap: () {
            //! openCategories
            Navigator.pop(context);
            pushTo(context, AppRoutes.categories);
          },
        ),
      ],
    );
  }

  Widget _buildInfoSection() {
    return Column(
      children: [
        _buildNavTile(
          title: 'How it works',
          icon: Icons.auto_awesome_outlined,
          isActive: false,
          onTap: () {
            //! openGuide
            Navigator.pop(context);
            pushTo(context, AppRoutes.howwork);
          },
        ),
        _buildNavTile(
          title: 'About Us',
          icon: Icons.info_outline_rounded,
          isActive: false,
          onTap: () {
            //! openAbout
            Navigator.pop(context);
            pushTo(context, AppRoutes.aboutus);
          },
        ),
      ],
    );
  }

  Widget _buildNavTile({
    required String title,
    required IconData icon,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: InkWell(
        onTap: onTap,
        borderRadius: AppConsts.raduis_small,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: isActive
                ? AppColors.prim1.withValues(alpha: 0.1)
                : Colors.transparent,
            borderRadius: AppConsts.raduis_small,
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: isActive
                    ? AppColors.prim1
                    : AppColors.dark_blue.withValues(alpha: 0.7),
                size: 26,
              ),
              const SizedBox(width: 16),
              Text(
                title,
                style: AppTextStyles.bodyLarge.copyWith(
                  color: isActive ? AppColors.prim1 : AppColors.dark_blue,
                  fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                ),
              ),
              if (isActive) ...[
                const Spacer(),
                const CircleAvatar(radius: 3, backgroundColor: AppColors.prim1),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const Divider(),
          const SizedBox(height: 12),
          InkWell(
            onTap: () {
              //! logout
              context.read<AuthCubit>().logout(context);
            },
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.red.withValues(alpha: 0.2)),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.logout_rounded,
                    color: AppColors.red,
                    size: 22,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Logout Account',
                    style: AppTextStyles.bodyLarge.copyWith(
                      color: AppColors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            "Version 1.0.4",
            style: AppTextStyles.labelLarge.copyWith(color: AppColors.gray),
          ),
        ],
      ),
    );
  }
}
