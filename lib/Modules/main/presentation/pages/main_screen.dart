import 'package:WinWin/Modules/auth/domain/entities/user_entitie.dart';
import 'package:WinWin/Modules/auth/presentation/cubit/user_cubit/user_cubit.dart';
import 'package:WinWin/Modules/chat/presentation/screens/chat_screen.dart';
import 'package:WinWin/Modules/home/presentation/pages/home_screen.dart';
import 'package:WinWin/Modules/main/presentation/pages/saved_screen.dart';
import 'package:WinWin/Modules/main/presentation/pages/sell_screen.dart';
import 'package:WinWin/Modules/main/presentation/widgets/main_drawer.dart';
import 'package:WinWin/Modules/profile/presentation/pages/profile_screen.dart';
import 'package:WinWin/core/consts/app_const.dart';
import 'package:WinWin/core/services/cache/cache_helper.dart';
import 'package:WinWin/core/themes/app_colors.dart';
import 'package:WinWin/core/themes/app_textstyle.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late final PersistentTabController _controller;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _controller = PersistentTabController(initialIndex: 0);

    _controller.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });

    //* Initial Data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (context.read<UserCubit>().currentuser == null) {
        //! fetchSellers
        context.read<UserCubit>().getAllSellers();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: MainDrawer(
        controller: _controller,
        onIndexChanged: () {
          setState(() {});
        },
      ),
      appBar: _controller.index == 0 ? _buildModernAppBar() : null,
      body: PersistentTabView(
        context,
        controller: _controller,
        screens: _buildScreens(),
        items: _navBarsItems(),
        navBarHeight: 75,
        backgroundColor: Theme.of(context).cardColor,
        handleAndroidBackButtonPress: true,
        resizeToAvoidBottomInset: true,
        stateManagement: true,
        hideNavigationBarWhenKeyboardAppears: true,
        padding: const EdgeInsets.only(top: 8, bottom: 8),
        onItemSelected: (index) {
          //! switchTab
          setState(() {});
        },
        decoration: NavBarDecoration(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          colorBehindNavBar: AppColors.white,
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withValues(alpha: 0.08),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        animationSettings: const NavBarAnimationSettings(
          navBarItemAnimation: ItemAnimationSettings(
            duration: AppConsts.duration,
            curve: Curves.easeInOutCubic,
          ),
          screenTransitionAnimation: ScreenTransitionAnimationSettings(
            animateTabTransition: true,
            duration: AppConsts.duration,
            screenTransitionAnimationType: ScreenTransitionAnimationType.fadeIn,
          ),
        ),
        confineToSafeArea: true,
        navBarStyle: NavBarStyle.style10,
      ),
    );
  }

  //* Custom AppBar
  PreferredSizeWidget _buildModernAppBar() {
    final user = CacheHelper.getCachedUserModel();
    return AppBar(
      toolbarHeight: 80,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      titleSpacing: 0,
      title: Padding(
        padding: AppConsts.pagepadding,
        child: Row(
          children: [
            GestureDetector(
              onTap: () {
                //! openDrawer
                _scaffoldKey.currentState?.openDrawer();
              },
              child: _buildProfileAvatar(user),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Welcome back,',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.half_black,
                    ),
                  ),
                  Text(
                    user?.name ?? 'Guest',
                    style: AppTextStyles.bodyLarge.copyWith(
                      color: AppColors.dark_blue,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Text(
              'Win Win',
              style: AppTextStyles.headlineLarge.copyWith(
                color: AppColors.prim1,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
      ),
      bottom: const PreferredSize(
        preferredSize: Size.fromHeight(2),
        child: Divider(height: 1, thickness: 0.5, color: AppColors.accent),
      ),
    );
  }

  //* Avatar Builder
  Widget _buildProfileAvatar(SellerEntitiy? user) {
    final hasImage =
        user?.image != null &&
        user!.image!.isNotEmpty &&
        user.image!.startsWith('https://');

    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.prim1, width: 2),
      ),
      child: CircleAvatar(
        radius: 24,
        backgroundColor: AppColors.accent.withValues(alpha: 0.1),
        child: hasImage
            ? ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: CachedNetworkImage(
                  imageUrl: user.image!,
                  fit: BoxFit.cover,
                  width: 48,
                  height: 48,
                  placeholder: (context, url) =>
                      const CircularProgressIndicator(strokeWidth: 2),
                  errorWidget: (context, url, error) =>
                      const Icon(Icons.person, color: AppColors.prim1),
                ),
              )
            : Text(
                user?.name != null && user!.name!.length > 1
                    ? user.name!.substring(0, 1).toUpperCase()
                    : 'W',
                style: AppTextStyles.headlineMedium.copyWith(
                  color: AppColors.prim1,
                  fontSize: 20,
                ),
              ),
      ),
    );
  }

  //* Navigation Screens
  List<Widget> _buildScreens() {
    final currentuser = CacheHelper.getCachedUserModel();
    return [
      const HomeScreen(),
      const ChatScreen(),
      const SellScreen(),
      const SavedScreen(),
      ProfileScreen(seller: currentuser),
    ];
  }

  //* Navigation Items
  List<PersistentBottomNavBarItem> _navBarsItems() {
    return [
      _buildNavItem(Icons.grid_view_rounded, "Home"),
      _buildNavItem(Icons.chat_bubble_outline_rounded, "Chat"),
      _buildNavItem(Icons.add_circle_outline_rounded, "Sell"),
      _buildNavItem(Icons.favorite_outline_rounded, "Saved"),
      _buildNavItem(Icons.person_2_outlined, "Profile"),
    ];
  }

  //* Nav Item Builder
  PersistentBottomNavBarItem _buildNavItem(IconData icon, String title) {
    return PersistentBottomNavBarItem(
      icon: Icon(icon),
      title: title,
      iconSize: 26,
      activeColorPrimary: AppColors.prim1,
      inactiveColorPrimary: AppColors.gray,
      activeColorSecondary: AppColors.white,
      textStyle: AppTextStyles.labelLarge.copyWith(fontWeight: FontWeight.w600),
    );
  }
}
