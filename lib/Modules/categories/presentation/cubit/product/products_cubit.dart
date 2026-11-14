import 'dart:developer';

import 'package:WinWin/Modules/categories/domain/entitie/product_entite.dart';
import 'package:WinWin/Modules/categories/domain/repos/product_repo.dart';
import 'package:WinWin/core/helper/response_helper.dart';
import 'package:WinWin/core/services/api/domain/error_handler/network_exceptions.dart';
import 'package:bloc/bloc.dart';
import 'package:intl/intl.dart';
import 'package:meta/meta.dart';

part 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final ProductRepo productRepo;
  ProductsCubit(this.productRepo) : super(ProductsInitial());

  List<ProductEntite> products = [];
  List<ProductEntite> filteredproducts = [];
  List<ProductEntite> todayproducts = [];
  List<ProductEntite> newproducts = [];

  //* get all products
  Future<void> getAllProduct() async {
    try {
      emit(ProductsLoading());
      final result = await productRepo.getAllProduct();
      result.when(
        success: (data) {
          if (data.result != null) {
            try {
              if (!isClosed) {
                products = data.result ?? [];
                emit(ProductsSuccess(products: products));
              }
            } catch (e) {
              if (!isClosed) {
                emit(ProductsError("Parsing Error: $e"));
              }
            }
          } else {
            if (!isClosed) {
              emit(ProductsError("No Product"));
            }
          }
        },
        failure: (networkException) {
          if (!isClosed) {
            emit(
              ProductsError(
                NetworkExceptions.getErrorMessage(networkException),
              ),
            );
            ResponseHelper.onNetworkFailure(networkException: networkException);
          }
        },
      );
    } catch (e) {
      emit(ProductsError("Unable to process the data"));
    }
  }

  //* get product by id
  ProductEntite getProductById(int id) {
    try {
      return products.firstWhere((element) => element.id == id);
    } catch (e) {
      // return null;
      return ProductEntite(
        id: id,
        images: [],
        title: 'title',
        description: 'description',
        price: 0.0,
        category: 'category',
        date: 'date',
        condition: 'condition',
        isSold: false,
        features: [],
        auther: null,
      );
    }
  }

  //* sort today products
  void sortTodayProduct() {
    final String today = DateFormat("dd/MM/yy").format(DateTime.now());
    todayproducts = products.where((e) => e.date == today).toList();
    emit(ProductsSuccess(products: todayproducts));
  }

  //* sort new products
  Future<void> sortNewProduct() async {
    emit(ProductsLoading());
    newproducts.clear();
    final String today = DateFormat("dd/MM/yy").format(DateTime.now());

    final todayProducts = products.where((e) => e.date == today).toList();

    if (todayProducts.isNotEmpty) {
      newproducts.addAll(todayProducts);
    } else {
      final DateTime oneWeekAgo = DateTime.now().subtract(
        const Duration(days: 7),
      );

      for (var product in products) {
        if (product.date != null && product.date!.isNotEmpty) {
          try {
            final DateTime productDate = DateFormat(
              "dd/MM/yy",
            ).parse(product.date!);

            if (productDate.isAfter(oneWeekAgo) ||
                productDate.isAtSameMomentAs(oneWeekAgo)) {
              newproducts.add(product);
            }
          } catch (e) {
            log('Error parsing date for product: ${product.title}, error: $e');
          }
        }
      }

      newproducts.sort((a, b) {
        try {
          final DateTime dateA = DateFormat("dd/MM/yy").parse(a.date!);
          final DateTime dateB = DateFormat("dd/MM/yy").parse(b.date!);
          return dateB.compareTo(dateA);
        } catch (e) {
          return 0;
        }
      });
    }
    emit(ProductsSuccess(products: newproducts));
  }

  //* sort products by category
  Future<List<ProductEntite>> sortProductsByCategory(String category) async {
    if (products.isEmpty) {
      await getAllProduct();
    }

    final filteredProducts = products.where((product) {
      final productCategory = product.category.toLowerCase();
      final searchCategory = category.toLowerCase();
      final matches = productCategory.contains(searchCategory);
      return matches;
    }).toList();

    filteredproducts = filteredProducts;
    return filteredProducts;
  }

  //* search products
  void searchProducts(String query) {
    filteredproducts = products
        .where(
          (product) =>
              product.title.toLowerCase().contains(query.toLowerCase()) ||
              product.category.toLowerCase().contains(query.toLowerCase()) ||
              product.condition.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
    emit(ProductsSuccess(products: filteredproducts));
  }
}
