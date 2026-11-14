import 'package:WinWin/Modules/categories/domain/entitie/product_entite.dart';
import 'package:WinWin/Modules/categories/presentation/cubit/product/products_cubit.dart';
import 'package:WinWin/core/consts/app_const.dart';
import 'package:WinWin/core/routes/navigation_data.dart';
import 'package:WinWin/core/shared/widgets/animations/fadein_animated.dart';
import 'package:WinWin/core/shared/widgets/components/product_item.dart';
import 'package:WinWin/core/themes/app_colors.dart';
import 'package:WinWin/core/themes/app_responsive.dart';
import 'package:WinWin/core/themes/app_textstyle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CategorytypeScreen extends StatefulWidget {
  const CategorytypeScreen({super.key, required this.title});

  final String title;

  @override
  State<CategorytypeScreen> createState() => _CategorytypeScreenState();
}

class _CategorytypeScreenState extends State<CategorytypeScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      await _loadProducts();
    });
  }

  Future<void> _loadProducts() async {
    if (context.read<ProductsCubit>().filteredproducts.isEmpty || true) {
      await context.read<ProductsCubit>().getAllProduct();
    }
    if (!mounted) return;
    await context.read<ProductsCubit>().sortProductsByCategory(widget.title);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  int _crossAxisCount(BuildContext context) =>
      Responsive.isTablet(context) || Responsive.isDesktop(context) ? 3 : 2;

  @override
  Widget build(BuildContext context) {
    final displayTitle = widget.title.isEmpty ? 'All' : widget.title;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: RefreshIndicator(
        // displacement: 20,
        color: AppColors.prim1,
        onRefresh: () async {
          if (!mounted) return;
          await _loadProducts();
        },
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            //* AppBar
            SliverAppBar(
              pinned: true,
              floating: false,
              expandedHeight: 90,
              elevation: 0,
              scrolledUnderElevation: 1,
              shadowColor: Theme.of(
                context,
              ).colorScheme.shadow.withValues(alpha: 0.08),
              backgroundColor: Theme.of(context).colorScheme.surface,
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
                centerTitle: true,
                titlePadding: const EdgeInsets.only(
                  bottom: 14,
                  left: 48,
                  right: 48,
                ),
                title: Text(
                  displayTitle,
                  style: AppTextStyles.headlineMedium.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),

            //* SearchBar
            SliverPersistentHeader(
              pinned: true,
              delegate: _SearchBarDelegate(
                child: _SearchField(
                  controller: _searchController,
                  onChanged: (value) {
                    //! searchProducts
                    context.read<ProductsCubit>().searchProducts(value);
                  },
                ),
              ),
            ),

            //* ProductGrid
            BlocBuilder<ProductsCubit, ProductsState>(
              builder: (context, state) {
                if (state is ProductsLoading) {
                  return const SliverFillRemaining(
                    child: Center(child: CircularProgressIndicator()),
                  );
                }

                if (state is ProductsError) {
                  return SliverFillRemaining(
                    child: _ErrorView(message: state.error),
                  );
                }

                if (state is ProductsSuccess && state.products.isEmpty) {
                  return const SliverFillRemaining(child: _EmptyView());
                }

                final products = state is ProductsSuccess
                    ? state.products
                    : <ProductEntite>[];

                return SliverPadding(
                  padding: AppConsts.pagepadding.copyWith(top: 8, bottom: 8),
                  sliver: SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: _crossAxisCount(context),
                      childAspectRatio: 0.535,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) => FadeINAnimated(
                        delay_milisec: AppConsts.fadeinDelay + (index * 50),
                        widget: ProductItem(product: products[index]),
                      ),
                      childCount: products.length,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Search Field ─────────────────────────────────────────────────────────────

class _SearchField extends StatelessWidget {
  const _SearchField({required this.controller, required this.onChanged});

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(14),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: AppTextStyles.bodyMedium.copyWith(
          color: Theme.of(context).colorScheme.onSurface,
        ),
        decoration: InputDecoration(
          hintText: 'Search products...',
          hintStyle: AppTextStyles.bodyMedium.copyWith(
            color: Theme.of(
              context,
            ).colorScheme.onSurfaceVariant.withValues(alpha: 0.55),
          ),
          prefixIcon: Icon(
            Icons.search_rounded,
            size: 20,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          suffixIcon: ValueListenableBuilder<TextEditingValue>(
            valueListenable: controller,
            builder: (_, value, __) => value.text.isEmpty
                ? const SizedBox.shrink()
                : IconButton(
                    icon: Icon(
                      Icons.close_rounded,
                      size: 18,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                    onPressed: () {
                      //! clearSearch
                      controller.clear();
                      onChanged('');
                    },
                  ),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 13),
        ),
      ),
    );
  }
}

// ─── Persistent Header Delegate ───────────────────────────────────────────────

class _SearchBarDelegate extends SliverPersistentHeaderDelegate {
  const _SearchBarDelegate({required this.child});

  final Widget child;

  @override
  double get minExtent => 72;

  @override
  double get maxExtent => 72;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: Theme.of(context).colorScheme.surface,
      padding: AppConsts.pagepadding.copyWith(top: 10, bottom: 14),
      child: child,
    );
  }

  @override
  bool shouldRebuild(_SearchBarDelegate oldDelegate) =>
      oldDelegate.child != child;
}

// ─── Empty State ──────────────────────────────────────────────────────────────

class _EmptyView extends StatelessWidget {
  const _EmptyView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.inventory_2_outlined,
              size: 36,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'No products found',
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Try a different search or category',
            style: AppTextStyles.bodySmall.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Error View ───────────────────────────────────────────────────────────────

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.errorContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.error_outline_rounded,
              size: 34,
              color: Theme.of(context).colorScheme.onErrorContainer,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'Something went wrong',
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodySmall.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
