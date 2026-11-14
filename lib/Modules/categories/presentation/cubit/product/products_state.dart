part of 'products_cubit.dart';

@immutable
sealed class ProductsState {}

final class ProductsInitial extends ProductsState {}

final class ProductsLoading extends ProductsState {}

final class ProductsSuccess extends ProductsState {
  final List<ProductEntite> products;

  ProductsSuccess({required this.products});
}

final class ProductsError extends ProductsState {
  final String error;
  ProductsError(this.error);
}
