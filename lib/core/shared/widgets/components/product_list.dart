import 'package:WinWin/Modules/categories/domain/entitie/product_entite.dart';
import 'package:WinWin/Modules/categories/presentation/cubit/product/products_cubit.dart';
import 'package:WinWin/core/consts/app_const.dart';
import 'package:WinWin/core/shared/widgets/animations/fadein_animated.dart';
import 'package:WinWin/core/shared/widgets/components/product_item.dart';
import 'package:WinWin/core/shared/widgets/components/product_item_shimmer.dart';
import 'package:WinWin/core/themes/app_textstyle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// class ProductList extends StatefulWidget {
//   const ProductList({super.key, required this.category});
//   final String category;

//   @override
//   State<ProductList> createState() => _ProductListState();
// }

// class _ProductListState extends State<ProductList> {
//   List<ProductEntite> products = [];

//   @override
//   void initState() {
//     super.initState();
//     _loadProducts();
//   }

//   Future<void> _loadProducts() async {
//     final cubit = context.read<ProductsCubit>();

//     if (widget.category != '') {
//       products = await cubit.sortProductsByCategory(widget.category);
//     } else {
//       if (cubit.products.isEmpty) {
//         await cubit.getAllProduct();
//       }
//       products = cubit.products;
//     }

//     setState(() {});
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<ProductsCubit, ProductsState>(
//       builder: (context, state) {
//         final productCubit = context.read<ProductsCubit>();

//         if (state is ProductsSuccess) {
//           if (widget.category == '') {
//             products = productCubit.products;
//           }
//         }

//         if (state is ProductsLoading) {
//           return SizedBox(
//             height: 340,
//             child: ListView.separated(
//               scrollDirection: Axis.horizontal,
//               shrinkWrap: true,
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               separatorBuilder: (context, index) => const SizedBox(width: 16),
//               itemBuilder: (context, index) {
//                 return FadeINAnimated(
//                   delay_milisec: AppConsts.fadeinDelay + (index * 50),
//                   widget: const Center(child: ProductItemShimmer()),
//                 );
//               },
//               itemCount: 5,
//             ),
//           );
//         } else if (state is ProductsError) {
//           return Center(child: Text(state.error));
//         } else if (state is ProductsSuccess) {}
//         return SizedBox(
//           height: 340,
//           child: ListView.separated(
//             scrollDirection: Axis.horizontal,
//             shrinkWrap: true,
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             separatorBuilder: (context, index) => const SizedBox(width: 16),
//             itemBuilder: (context, index) {
//               return FadeINAnimated(
//                 delay_milisec: AppConsts.fadeinDelay + (index * 50),
//                 widget: Center(child: ProductItem(product: products[index])),
//               );
//             },
//             itemCount: products.length > 8 ? 8 : products.length,
//           ),
//         );
//       },
//     );
//   }
// }

class ProductList extends StatefulWidget {
  const ProductList({super.key, required this.category});
  final String category;

  @override
  State<ProductList> createState() => _ProductListState();
}

class _ProductListState extends State<ProductList> {
  List<ProductEntite> products = [];

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  //* Fetch products based on category or general list
  Future<void> _loadProducts() async {
    final cubit = context.read<ProductsCubit>();

    if (widget.category != '') {
      products = await cubit.sortProductsByCategory(widget.category);
    } else {
      if (cubit.products.isEmpty) {
        await cubit.getAllProduct();
      }
      products = cubit.products;
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductsCubit, ProductsState>(
      builder: (context, state) {
        final productCubit = context.read<ProductsCubit>();

        //* Update local list on successful state change
        if (state is ProductsSuccess) {
          if (widget.category == '') {
            products = productCubit.products;
          }
        }

        if (state is ProductsLoading) {
          return SizedBox(
            height: 360,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              separatorBuilder: (context, index) => const SizedBox(width: 16),
              itemBuilder: (context, index) {
                return FadeINAnimated(
                  delay_milisec: AppConsts.fadeinDelay + (index * 50),
                  widget: const Center(child: ProductItemShimmer()),
                );
              },
              itemCount: 5,
            ),
          );
        } else if (state is ProductsError) {
          return Center(
            child: Text(
              state.error,
              style: AppTextStyles.bodyMedium.copyWith(color: Colors.redAccent),
            ),
          );
        }

        return SizedBox(
          height: 360,
          child: ListView.separated(
            clipBehavior: Clip.none,
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            separatorBuilder: (context, index) => const SizedBox(width: 16),
            itemBuilder: (context, index) {
              return FadeINAnimated(
                delay_milisec: AppConsts.fadeinDelay + (index * 50),
                widget: ProductItem(product: products[index]),
              );
            },
            itemCount: products.length > 8 ? 8 : products.length,
          ),
        );
      },
    );
  }
}
