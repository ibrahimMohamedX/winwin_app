import 'package:WinWin/Modules/auth/presentation/cubit/user_cubit/user_cubit.dart';
import 'package:WinWin/Modules/auth/presentation/cubit/user_cubit/user_state.dart';
import 'package:WinWin/Modules/categories/presentation/cubit/product/products_cubit.dart';
import 'package:WinWin/Modules/categories/presentation/widget/category_item.dart';
import 'package:WinWin/Modules/home/data/models/category_model.dart';
import 'package:WinWin/Modules/home/presentation/widgets/top_seller.dart';
import 'package:WinWin/Modules/home/presentation/widgets/slider_item.dart';
import 'package:WinWin/Modules/home/presentation/widgets/slider_item_shimmer.dart';
import 'package:WinWin/Modules/home/presentation/widgets/top_seller_shimmer.dart';
import 'package:WinWin/core/consts/app_assets.dart';
import 'package:WinWin/core/routes/app_routes.dart';
import 'package:WinWin/core/routes/navigation_data.dart';
import 'package:WinWin/core/consts/app_const.dart';
import 'package:WinWin/core/shared/widgets/animations/fadein_animated.dart';
import 'package:WinWin/core/shared/widgets/components/main_textfiled.dart';
import 'package:WinWin/core/shared/widgets/components/product_list.dart';
import 'package:WinWin/core/themes/app_colors.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart' as intl;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final CarouselSliderController _sliderController = CarouselSliderController();
  int _currentSliderIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  //* Fetch all products and sort for initial state
  Future<void> _loadData() async {
    await context.read<ProductsCubit>().getAllProduct();
    await context.read<UserCubit>().getAllSellers(
      shouldGetCurrentSeller: false,
    );
    await context.read<ProductsCubit>().sortNewProduct();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: const Color(0xFF0F1419),
      body: RefreshIndicator(
        edgeOffset: 100,
        color: AppColors.prim1,
        strokeWidth: 2.5,
        //* Triggers data reload on pull gesture
        onRefresh: () async {
          await _loadData();
        },
        child: FadeINAnimated(
          delay_milisec: AppConsts.fadeinDelay,
          widget: CustomScrollView(
            physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            slivers: [
              //* Premium header with gradient
              SliverAppBar(
                floating: true,
                snap: true,
                backgroundColor: Colors.transparent,
                elevation: 0,
                toolbarHeight: 90,
                flexibleSpace: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        const Color(0xFF27BAD4),
                        const Color.fromARGB(
                          92,
                          39,
                          186,
                          212,
                        ).withValues(alpha: 0.1),
                      ],
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),

                    // child: Column(
                    //   mainAxisAlignment: MainAxisAlignment.end,
                    //   crossAxisAlignment: CrossAxisAlignment.start,
                    //   children: [
                    //     Text(
                    //       'Discover More',
                    //       style: Theme.of(context).textTheme.headlineSmall
                    //           ?.copyWith(
                    //             color: Colors.black,
                    //             fontWeight: FontWeight.bold,
                    //             fontSize: 24,
                    //           ),
                    //     ),
                    //     const SizedBox(height: 4),
                    //     Text(
                    //       'Explore amazing deals today',
                    //       style: TextStyle(
                    //         color: Colors.black.withValues(alpha: 0.6),
                    //         fontSize: 14,
                    //       ),
                    //     ),
                    //   ],
                    // ),
                    child: InkWell(
                      onTap: () => pushTo(context, AppRoutes.cateforyType, ''),
                      child: AbsorbPointer(
                        child: MainTextField(
                          hintText: 'Search',
                          readonly: true,
                          suffixIcon: Padding(
                            padding: const EdgeInsets.all(10),
                            child: SvgPicture.asset(AppIcons.Ssearch),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              //* Top deals hero carousel section with enhanced styling
              SliverToBoxAdapter(child: _buildSliderSection()),

              //* Top sellers section with improved UI
              SliverToBoxAdapter(
                child: BlocBuilder<UserCubit, UserState>(
                  builder: (context, state) {
                    if (state is UserError) {
                      return Center(child: Text(state.error));
                    }
                    if (state is UserLoading) {
                      return const TopSellersShimmer();
                    }
                    if (context.read<UserCubit>().sellers.isNotEmpty) {
                      final sellers = context.read<UserCubit>().sellers;
                      return TopSellersWidget(
                        sellers: sellers,
                        onViewSeller: (s) =>
                            pushTo(context, AppRoutes.profile, s),
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ),

              //* Featured section with gradient
              SliverToBoxAdapter(child: _buildFeaturedHeader()),

              //* Featured categories - enhanced grid
              _buildCategoryGrid(),

              //* Product sections with improved spacing
              _buildProductSections(),

              //* Bottom padding for scroll clearance
              const SliverToBoxAdapter(child: SizedBox(height: 40)),
            ],
          ),
        ),
      ),
    );
  }

  //* Enhanced hero slider with modern styling
  Widget _buildSliderSection() {
    bool isRTL = intl.Bidi.detectRtlDirectionality('test');
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 28),
      child: Column(
        children: [
          BlocBuilder<ProductsCubit, ProductsState>(
            builder: (context, state) {
              final productCubit = context.read<ProductsCubit>();

              //* Show skeleton loading during data fetch
              if (state is ProductsLoading) {
                return const SliderProductShimmer();
              } else if (state is ProductsError) {
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      state.error,
                      style: TextStyle(
                        color: Colors.black.withValues(alpha: 0.6),
                      ),
                    ),
                  ),
                );
              }

              return Column(
                children: [
                  Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      ClipRRect(
                        child: CarouselSlider.builder(
                          carouselController: _sliderController,
                          itemCount: 15,
                          itemBuilder: (context, index, realIndex) => Container(
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(28),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.prim1.withValues(alpha: 0.3),
                                  blurRadius: 30,
                                  offset: const Offset(0, 15),
                                ),
                              ],
                            ),
                            child: SliderItem(
                              products: productCubit.products,
                              isRTL: isRTL,
                              itemIndex: index,
                            ),
                          ),
                          options: CarouselOptions(
                            height: 260,
                            autoPlayAnimationDuration: AppConsts.duration,
                            viewportFraction: 0.92,
                            enlargeCenterPage: true,
                            enlargeFactor: 0.15,
                            autoPlay: true,
                            autoPlayCurve: Curves.easeInOut,
                            autoPlayInterval: const Duration(seconds: 5),
                            onPageChanged: (index, reason) {
                              setState(() => _currentSliderIndex = index);
                            },
                          ),
                        ),
                      ),
                      //* Indicator dots with modern style
                      Positioned(
                        bottom: 20,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            15,
                            (index) => AnimatedContainer(
                              duration: AppConsts.duration,

                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              width: _currentSliderIndex == index ? 30 : 10,
                              height: 10,
                              decoration: BoxDecoration(
                                // shape: BoxShape.circle,
                                borderRadius: BorderRadius.circular(20),
                                color: _currentSliderIndex == index
                                    ? AppColors.prim1
                                    : Colors.grey.withValues(alpha: 0.3),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  //* Featured section header with gradient background
  Widget _buildFeaturedHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.prim1.withValues(alpha: 0.3),
                  AppColors.prim1.withValues(alpha: 0.1),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppColors.prim1.withValues(alpha: 0.4),
                width: 1,
              ),
            ),
            child: const Text(
              '✨ Featured Categories',
              style: TextStyle(
                color: AppColors.prim1,
                fontSize: 12,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Shop by Category',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    pushTo(context, AppRoutes.categories);
                  },
                  borderRadius: BorderRadius.circular(12),
                  child: const Padding(
                    padding: EdgeInsets.all(8),
                    child: Row(
                      children: [
                        Text(
                          'View All',
                          style: TextStyle(
                            color: AppColors.prim1,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(width: 4),
                        Icon(
                          Icons.arrow_forward,
                          color: AppColors.prim1,
                          size: 16,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  //* Enhanced category grid with gradient cards
  Widget _buildCategoryGrid() {
    final categories = CategoryModel.categories(context);
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 0.81,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) => Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF1a1f26), Color(0xFF252d36)],
              ),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.08),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: CategoryItem(categoryItem: categories[index]),
          ),
          childCount: categories.length > 4 ? 4 : categories.length,
        ),
      ),
    );
  }

  //* Enhanced product sections with modern styling
  Widget _buildProductSections() {
    return SliverList(
      delegate: SliverChildListDelegate([
        const SizedBox(height: 40),
        _buildProductRow(title: 'New Arrivals', category: '', emoji: '🆕'),
        const SizedBox(height: 40),
        _buildProductRow(
          title: 'Kids Collection',
          category: 'Kids',
          emoji: '👶',
        ),
        const SizedBox(height: 40),
        _buildProductRow(
          title: 'Tech & Mobiles',
          category: 'Mobiles',
          emoji: '📱',
        ),
        const SizedBox(height: 40),
        _buildProductRow(
          title: 'Electronics',
          category: 'Electronics',
          emoji: '⚡',
        ),
      ]),
    );
  }

  //* Enhanced product row with header styling
  Widget _buildProductRow({
    required String title,
    required String category,
    required String emoji,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(emoji, style: const TextStyle(fontSize: 24)),
                  const SizedBox(width: 12),
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ],
              ),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    pushTo(context, AppRoutes.cateforyType, category);
                  },
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    decoration: BoxDecoration(
                      border: AppConsts.border_prim,
                      borderRadius: AppConsts.raduis_medium,
                    ),
                    padding: const EdgeInsets.all(8),
                    child: const Row(
                      children: [
                        Text(
                          'More',
                          style: TextStyle(
                            color: AppColors.prim1,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(width: 4),
                        Icon(
                          Icons.arrow_forward,
                          color: AppColors.prim1,
                          size: 16,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          //* Horizontal product list populated via category logic
          ProductList(category: category),
        ],
      ),
    );
  }
}
