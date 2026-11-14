import 'package:WinWin/Modules/categories/domain/entitie/product_entite.dart';
import 'package:WinWin/core/services/cache/cache_helper.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

part 'saved_state.dart';

class SavedCubit extends Cubit<SavedState> {
  SavedCubit() : super(SavedInitial()) {
    _initializeSavedProducts();
  }

  List<ProductEntite> savedProducts = [];
  final savedbox = Hive.box<ProductEntite>(CacheHelper.KSavedBox);

  Future<void> _initializeSavedProducts() async {
    emit(SavedLoading());
    try {
      savedProducts = savedbox.values.toList();
      emit(SavedLoaded(products: savedProducts));
    } catch (e) {
      emit(SavedError(message: e.toString()));
    }
  }

  void addProduct(ProductEntite product) {
    if (!isProductSaved(product)) {
      savedProducts.add(product);
      savedbox.put(product.id, product);
      emit(SavedLoaded(products: savedProducts));
    }
  }

  void removeProduct(ProductEntite product) {
    if (isProductSaved(product)) {
      savedProducts.remove(product);
      savedbox.delete(product.id);
      emit(SavedLoaded(products: savedProducts));
    }
  }

  void clearSavedProducts() {
    savedProducts.clear();
    emit(SavedLoaded(products: savedProducts));
  }

  //* isProductSaved
  bool isProductSaved(ProductEntite product) {
    return savedProducts.any((p) => p.id == product.id);
  }
}
